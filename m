From: "Gregor Burger" <burger.gregor@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cudaPackages.cuda_nvcc: wrap nvcc to make its output reproducible
Date: Sat, 21 Nov 2026 14:47:21 +0000
Message-ID: <591347.patch.be955e4a440d@nixpkgs.nixlore.dev>
In-Reply-To: <591347@nixpkgs.nixlore.dev>
References: <591347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591347/commits/be955e4a440db3059a1be15a3949f53040fd5c65
X-GitHub-Login: gregorburger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nvcc puts its process ID into the names of its intermediate files and
into some symbol names and these end up in the objects.

Replace the old makeBinaryWrapper with a new C++ based wrapper, similar
to the nvlink wrapper, that includes the changes to make the output
reproducible. The wrapper checks if a source file is provided and adds
--frandom-seed (CUDA >= 12.9), --keep and --keep-dir with appropriate
arguments. The wrapper is needed because the arguments need to be
different per compiled file.

The wrapper also tries to not overwrite already specified parameters
needed for reproducibility. On CUDA before 12.9 source files with only
templates stay non-reproducible. Details are added to the README.md.

The approach was chosen to be similar to the nvlink wrapper with one
deviation, the wrapper needs the path to the backend compiler and
whether nvcc supports --frandom-seed (CUDA >= 12.9), these arguments are
passed in via defines. The wrapper is therefore compiled once per
backend compiler and seed flag support, instead of once for all releases
like the nvlink wrapper.

Common code between the nvlink and nvcc wrapper was extracted to a
wrapper.hpp header.

Assisted-by: Claude Code (Claude Fable 5.2)
---
 .../cuda-modules/packages/cuda_nvcc/README.md | 126 ++++++-
 .../packages/cuda_nvcc/nvcc-wrapper.nix       |  44 +++
 .../packages/cuda_nvcc/nvlink-wrapper.cpp     | 357 ------------------
 .../packages/cuda_nvcc/nvlink-wrapper.nix     |   5 +-
 .../packages/cuda_nvcc/package.nix            |  22 +-
 .../cuda-modules/packages/cuda_nvcc/tests.nix | 286 +++++++++++++-
 .../packages/cuda_nvcc/tests/fake-nvlink      |  30 --
 .../packages/cuda_nvcc/tests/fake-tool        |  30 ++
 .../packages/cuda_nvcc/tests/templates.cu     |  13 +
 .../cuda_nvcc/wrappers/nvcc-wrapper.cpp       | 202 ++++++++++
 .../cuda_nvcc/wrappers/nvlink-wrapper.cpp     | 267 +++++++++++++
 .../packages/cuda_nvcc/wrappers/wrapper.hpp   | 120 ++++++
 12 files changed, 1086 insertions(+), 416 deletions(-)
 create mode 100644 pkgs/development/cuda-modules/packages/cuda_nvcc/nvcc-wrapper.nix
 delete mode 100644 pkgs/development/cuda-modules/packages/cuda_nvcc/nvlink-wrapper.cpp
 delete mode 100755 pkgs/development/cuda-modules/packages/cuda_nvcc/tests/fake-nvlink
 create mode 100755 pkgs/development/cuda-modules/packages/cuda_nvcc/tests/fake-tool
 create mode 100644 pkgs/development/cuda-modules/packages/cuda_nvcc/tests/templates.cu
 create mode 100644 pkgs/development/cuda-modules/packages/cuda_nvcc/wrappers/nvcc-wrapper.cpp
 create mode 100644 pkgs/development/cuda-modules/packages/cuda_nvcc/wrappers/nvlink-wrapper.cpp
 create mode 100644 pkgs/development/cuda-modules/packages/cuda_nvcc/wrappers/wrapper.hpp

diff --git a/pkgs/development/cuda-modules/packages/cuda_nvcc/README.md b/pkgs/development/cuda-modules/packages/cuda_nvcc/README.md
index a7ee243bab24..3c716a9078e0 100644
--- a/pkgs/development/cuda-modules/packages/cuda_nvcc/README.md
+++ b/pkgs/development/cuda-modules/packages/cuda_nvcc/README.md
@@ -1,9 +1,124 @@
 # cuda_nvcc
 
+## nvcc wrapper
+
+`bin/nvcc` is a wrapper around the nvcc of NVIDIA, which is installed as `bin/.nvcc-wrapped`. The wrapper is built from
+[`nvcc-wrapper.cpp`](./wrappers/nvcc-wrapper.cpp) by [`nvcc-wrapper.nix`](./nvcc-wrapper.nix) (`passthru.nvccWrapper`) with the
+ordinary stdenv, and copied into `cuda_nvcc`. It does two things:
+
+- It puts the host compiler that nvcc requires (`backendStdenv.cc`) on `PATH`.
+- It passes nvcc the options that make its output reproducible, so that a rebuild writes the same objects and
+  programs.
+
+Two facts are compiled into the wrapper: the directory of the host compiler, and whether nvcc has `--frandom-seed`.
+The wrapper is therefore built once for each combination of the two, not once for all CUDA releases.
+
+### Why
+
+Without these options, nvcc writes a different object each time it compiles the same source file. There are two
+causes.
+
+The first cause is the names of the intermediate files. nvcc names them after its process ID, for example
+`tmpxft_<pid>_<n>-<m>_<source>.cudafe1.cpp`, and the host compiler compiles the host code from them. The host compiler
+stores the file name in the symbol table of the object, as the `STT_FILE` symbol. It also names the function that runs
+the static initializers after the file: `_GLOBAL__sub_I_tmpxft_<pid>_...`. `strip -S` removes the `STT_FILE` symbol,
+but it does not remove the name of that function.
+
+The second cause is the names of entities with internal linkage, for example functions in an unnamed namespace. nvcc
+gives every source file an identifier and puts it into these names: `_INTERNAL_<identifier>...` and
+`_GLOBAL__N__<identifier>`. The names are used in the host code and in the device code. The identifier is the same in
+every build if the source file defines a function or a variable that has external linkage and is not a template. If
+the source file defines no such function or variable, the identifier contains the process ID. Source files that define
+only templates are an example, and some of the CUDA modules of OpenCV contain such files.
+
+nvcc has one option for each cause:
+
+- `--keep` tells nvcc not to remove its intermediate files. nvcc then names them after the source file:
+  `<source>.cudafe1.cpp`.
+- `--frandom-seed` tells nvcc to derive the identifier from a seed. nvcc has this option from CUDA 12.9. nvcc also
+  passes the seed to the host compiler as `-frandom-seed`. NVIDIA requires a different seed for every source file of a
+  program.
+
+These options cannot be set once for a whole build, for example through `NVCC_PREPEND_FLAGS` in `setupCudaHook`:
+
+- `--keep` needs a directory for the intermediate files (`--keep-dir`). With one directory for the whole build, two
+  source files that have the same name and are compiled at the same time would overwrite each other's files.
+- The seed would be the same for every source file.
+
+`--objdir-as-tempdir` looks like an alternative to `--keep`, because it names the intermediate files after the object
+and needs no directory. It has two problems:
+
+- It has no effect without `-c`. The object is then an intermediate file itself, and nvcc names it after the process
+  ID.
+- nvcc fails if the directory of the object is not writable, for example with `-o /dev/null`.
+
+### How
+
+The wrapper runs `.nvcc-wrapped` from its own directory. It finds that directory through `/proc/self/exe`, so this
+also works when the wrapper is run through a symbolic link, for example from `cudatoolkit`. nvcc gets the same
+`argv[0]` and the same environment, except for `PATH`.
+
+The wrapper adds options only if nvcc is given at least one source file. It reads the arguments and the options files
+(`-optf`) that they name, and it looks for two things: the names of the source files, and the options listed below.
+It computes a hash of the working directory and of the arguments, called `<id>` below. `<id>` is the same when the
+same command runs again in the same directory, as in a rebuild. It is different for every source file of a build.
+
+The wrapper passes these options:
+
+- `--frandom-seed=<id>`, from CUDA 12.9.
+- `--keep --keep-dir=$TMPDIR/nvcc-keep-<id>`. The wrapper creates this directory and removes it when nvcc exits. The
+  name of the directory must not be random, because the path of the intermediate files is part of the debugging
+  information of the host code (`-g`).
+
+The wrapper does not override the caller. The caller can set options on the command line, in an options file, in
+`NVCC_PREPEND_FLAGS` or in `NVCC_APPEND_FLAGS`.
+
+- If the caller passes a seed, the wrapper does not pass one.
+- If the caller passes `--keep`, `--keep-dir`, `--save-temps` or `--objdir-as-tempdir`, the wrapper passes neither
+  `--keep` nor `--keep-dir`. CMake depends on this: it identifies nvcc from the intermediate files that it tells nvcc
+  to keep.
+- If two of the source files have the same name, the wrapper passes neither `--keep` nor `--keep-dir`. Without `-c`,
+  nvcc keeps the objects in the same directory as the other intermediate files, so the second object would overwrite
+  the first.
+
+The wrapper puts its options before the options of the caller. nvcc uses the last value of an option, so an option of
+the caller that the wrapper missed still takes precedence.
+
+The wrapper never fails a build that nvcc would complete. If it cannot read an options file, it adds no options, and
+nvcc reports the error. If an options file is not a regular file (e.g. a pipe), the wrapper does not read it and adds
+no options, because nvcc would otherwise find it empty. If it cannot create the directory, or the directory exists and belongs to another user, it
+passes neither `--keep` nor `--keep-dir`.
+
+If the wrapper created a directory, it waits for nvcc and then removes the directory. While it waits, it treats nvcc
+as the nvlink wrapper treats nvlink, with the same code ([`wrapper.hpp`](./wrappers/wrapper.hpp)): it forwards signals, nvcc is
+killed if the wrapper dies, and the wrapper exits with the status of nvcc or is killed by the same signal. The section
+on the nvlink wrapper describes this. If the wrapper is killed with `SIGKILL`, the directory stays behind. The next
+run of the same command uses it and removes it. Without a directory, the wrapper replaces itself with nvcc.
+
+Two things are not fixed:
+
+- Before CUDA 12.9 there is no `--frandom-seed`. A source file that defines only templates and entities with internal
+  linkage still gets the process ID in its symbol names.
+- Objects still depend on the directory in which they are built. The identifier contains a hash of the path of the
+  source file, and debugging information contains the working directory.
+
+### Testing
+
+- `cudaPackages.cuda_nvcc.tests.nvcc-reproducible` compiles sources twice and compares the results. It also checks
+  that `bin/.nvcc-wrapped` without the wrapper still writes different objects. That check fails when a CUDA release no
+  longer needs the options.
+- `cudaPackages.cuda_nvcc.tests.nvcc-options` checks with nvcc that the options of the caller have their effect.
+- `cudaPackages.cuda_nvcc.tests.nvcc-wrapper` puts the installed wrapper next to a stand-in for nvcc
+  ([`tests/fake-tool`](./tests/fake-tool)). It checks which options the wrapper adds, and how the wrapper runs nvcc
+  and removes the directory.
+
+To check a package, build it twice and compare the outputs, for example with `nix-build --check`. A small test source
+can be reproducible where a package is not, so check the package itself.
+
 ## nvlink wrapper
 
 `bin/nvlink` is a wrapper around NVIDIA's nvlink, which is installed as `bin/.nvlink-wrapped`. The wrapper is built
-from [`nvlink-wrapper.cpp`](./nvlink-wrapper.cpp) by [`nvlink-wrapper.nix`](./nvlink-wrapper.nix)
+from [`nvlink-wrapper.cpp`](./wrappers/nvlink-wrapper.cpp) by [`nvlink-wrapper.nix`](./nvlink-wrapper.nix)
 (`passthru.nvlinkWrapper`) with the ordinary stdenv, once for every CUDA release, and copied into `cuda_nvcc`.
 
 ### Why
@@ -94,7 +209,7 @@ nvlink passes its paths on. No package in Nixpkgs uses these libraries to produc
   flag Clang rejects), and checks the notes in the results with `cuobjdump`; the results must not refer to `cuda_nvcc`
   or `cuda_cudart` (or Clang). `cuobjdump` also reads the notes of compressed fatbins (`-Xfatbin -compress-all`), in
   which Nix doesn't find references, so `nvcc-compressed` checks those. The `wrapper` test puts the installed wrapper
-  next to a stand-in for nvlink ([`tests/fake-nvlink`](./tests/fake-nvlink)) to check how it runs nvlink and handles
+  next to a stand-in for nvlink ([`tests/fake-tool`](./tests/fake-tool)) to check how it runs nvlink and handles
   its output. With CUDA 12.6, nvlink writes no note, so only the `wrapper` test checks the wrapper.
 - `cudaPackages.cuda_nvcc.gpuCheck` (requires a GPU) runs programs linked through the wrapper.
 
@@ -103,7 +218,8 @@ When the wrapper fails, run the command with `bin/.nvlink-wrapped` in place of `
 
 ### Development
 
-The wrapper is C++23 and builds with stdenv's compiler. Defining `NVLINK_WRAPPER_NO_MAIN` omits `main` and the code
-which runs nvlink, so `tokenize`, `findOutput`, and `scrub` (on a `std::span<char>` holding an output) can be exercised
-directly, e.g. by a fuzzer including the source file. Before changing it, check it with `clang-tidy`, `cppcheck`,
+Both wrappers are C++23 and build with stdenv's compiler. They share [`wrapper.hpp`](./wrappers/wrapper.hpp): how they read
+options files, find the tool they wrap, and run it. Defining `NVLINK_WRAPPER_NO_MAIN` omits `main` from the nvlink
+wrapper, so `tokenize`, `findOutput`, and `scrub` (on a `std::span<char>` holding an output) can be exercised directly,
+e.g. by a fuzzer including the source file. Before changing a wrapper, check it with `clang-tidy`, `cppcheck`,
 `g++ -fanalyzer`, and a build with `-fsanitize=address,undefined` running the tests above.
diff --git a/pkgs/development/cuda-modules/packages/cuda_nvcc/nvcc-wrapper.nix b/pkgs/development/cuda-modules/packages/cuda_nvcc/nvcc-wrapper.nix
new file mode 100644
index 000000000000..9453f8098cb6
--- /dev/null
+++ b/pkgs/development/cuda-modules/packages/cuda_nvcc/nvcc-wrapper.nix
@@ -0,0 +1,44 @@
+{
+  lib,
+  stdenv,
+  # The directory of the host compiler, which the wrapper puts on PATH.
+  compilerBindir,
+  # Whether nvcc has --frandom-seed.
+  frandomSeed,
+}:
+# The nvcc wrapper, which cuda_nvcc installs as bin/nvcc; see README.md. It runs .nvcc-wrapped from its own directory.
+# It is built with the ordinary stdenv, once for each host compiler and for whether nvcc has --frandom-seed.
+stdenv.mkDerivation {
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  name = "nvcc-wrapper";
+
+  src = ./wrappers;
+
+  dontConfigure = true;
+
+  # NOTE: libstdc++ is linked statically, as nvcc doesn't use it and may run with an incompatible one on
+  # LD_LIBRARY_PATH (e.g. from JAX).
+  buildPhase = ''
+    runHook preBuild
+    "$CXX" -std=c++23 -O2 -Wall -Wextra -static-libstdc++ -static-libgcc \
+      -DNVCC_WRAPPER_COMPILER_BINDIR='"${compilerBindir}"' \
+      -DNVCC_WRAPPER_FRANDOM_SEED=${if frandomSeed then "1" else "0"} \
+      nvcc-wrapper.cpp -o nvcc-wrapper
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+    install -D --mode=0755 nvcc-wrapper "$out/bin/nvcc-wrapper"
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Wrapper for nvcc which makes its output reproducible";
+    license = lib.licenses.mit;
+    platforms = lib.platforms.linux;
+    teams = [ lib.teams.cuda ];
+  };
+}
diff --git a/pkgs/development/cuda-modules/packages/cuda_nvcc/nvlink-wrapper.cpp b/pkgs/development/cuda-modules/packages/cuda_nvcc/nvlink-wrapper.cpp
deleted file mode 100644
index ade8e56a5862..000000000000
--- a/pkgs/development/cuda-modules/packages/cuda_nvcc/nvlink-wrapper.cpp
+++ /dev/null
@@ -1,357 +0,0 @@
-// Wrapper for nvlink which removes references to the Nix store from the command line nvlink records in its output; see
-// README.md. The real nvlink is .nvlink-wrapped, next to the wrapper.
-
-#include <algorithm>
-#include <array>
-#include <cerrno>
-#include <csignal>
-#include <cstdint>
-#include <cstdio>
-#include <cstring>
-#include <elf.h>
-#include <fcntl.h>
-#include <filesystem>
-#include <fstream>
-#include <iostream>
-#include <iterator>
-#include <optional>
-#include <ranges>
-#include <span>
-#include <stdexcept>
-#include <string>
-#include <string_view>
-#include <sys/prctl.h>
-#include <sys/stat.h>
-#include <sys/types.h>
-#include <sys/wait.h>
-#include <unistd.h>
-#include <utility>
-#include <vector>
-
-namespace {
-
-using namespace std::literals;
-
-struct Error : std::runtime_error {
-    using std::runtime_error::runtime_error;
-};
-
-// Overwrites with e's, as remove-references-to does, each hash of a path in the Nix store (32 characters of Nix's
-// base-32 alphabet, which lacks e), which is what Nix looks for to find references, whatever the spelling of the path.
-// Returns whether text changed.
-bool blankHashes(std::span<char> text) {
-    bool changed = false;
-    std::size_t run = 0;
-    for (std::size_t i = 0; i < text.size(); i++) {
-        run = "0123456789abcdfghijklmnpqrsvwxyz"sv.contains(text[i]) ? run + 1 : 0;
-        if (run == 32) {
-            std::ranges::fill(text.subspan(i - 31, 32), 'e');
-            changed = true;
-            run = 0;
-        }
-    }
-    return changed;
-}
-
-// Splits an options file into arguments the way nvlink does: arguments are separated by whitespace, double quotes
-// group, and a backslash escapes the next character. nvlink drops escaped double quotes as well.
-std::vector<std::string> tokenize(std::string_view contents) {
-    std::vector<std::string> args;
-    std::optional<std::string> arg;
-    bool quoted = false;
-    bool escaped = false;
-    for (const char c : contents) {
-        if (!escaped && c == '\\') {
-            escaped = true;
-        } else if (!escaped && c == '"') {
-            quoted = !quoted;
-            if (!arg) arg.emplace();
-        } else if (!escaped && !quoted && " \t\n\r\f\v"sv.contains(c)) {
-            if (arg) args.push_back(*std::exchange(arg, std::nullopt));
-        } else {
-            if (!arg) arg.emplace();
-            if (c != '"') *arg += c;
-            escaped = false;
-        }
-    }
-    if (escaped || quoted) throw Error("an options file ends in a backslash or a quotation");
-    if (arg) args.push_back(*arg);
-    return args;
-}
-
-// Returns the output (the last -o), including those in options files (comma-separated lists of files of arguments),
-// which nvcc uses for long command lines. This is the only part of nvlink's interface the wrapper depends on.
-std::optional<std::string> findOutput(std::span<const std::string> args, int depth = 0) {
-    if (depth == 16) throw Error("options files are nested too deeply");
-    constexpr std::array<std::pair<std::string_view, bool>, 4> options{
-        {{"-o", true}, {"--output-file", true}, {"-optf", false}, {"--options-file", false}}};
-    std::optional<std::string> output;
-    for (std::size_t i = 0; i < args.size(); i++) {
-        for (const auto &[name, isOutput] : options) {
-            const std::string_view arg = args[i];
-            if (!arg.starts_with(name) || (arg.size() != name.size() && arg[name.size()] != '=')) continue;
-            if (arg.size() == name.size() && i + 1 == args.size()) throw Error(args[i] + " is missing its value");
-            const std::string value = arg.size() == name.size() ? args[++i] : args[i].substr(name.size() + 1);
-            if (isOutput) {
-                output = value;
-                break;
-            }
-            for (const auto part : std::views::split(value, ',')) {
-                const std::string path(part.begin(), part.end());
-                if (path.empty()) continue;
-                // nvlink reads the options file again, so it can't be a pipe.
-                struct stat info{};
-                if (stat(path.c_str(), &info) != 0 || !S_ISREG(info.st_mode))
-                    throw Error("options file " + path + " is missing or not a regular file");
-                std::ifstream file(path);
-                if (!file) throw Error("cannot read options file " + path);
-                const std::string contents(std::istreambuf_iterator<char>(file), {});
-                if (auto nested = findOutput(tokenize(contents), depth + 1)) output = std::move(nested);
-            }
-            break;
-        }
-    }
-    return output;
-}
-
-// Returns the n bytes at offset off of the output, or throws if they're outside it.
-template <typename Output> std::vector<char> readBytes(Output &output, std::uint64_t off, std::uint64_t n) {
-    if (off > output.size() || n > output.size() - off) throw Error("the output is a malformed ELF file");
-    return output.read(off, n);
-}
-
-template <typename T, typename Output> T readValue(Output &output, std::uint64_t off) {
-    T value{};
-    std::ranges::copy(readBytes(output, off, sizeof(T)), reinterpret_cast<char *>(&value));
-    return value;
-}
-
-// Blanks the hashes in the .note.nv.tkinfo sections of the output, reading only the headers it needs and those
-// sections, and writing back only the sections which change; the output's size and layout are unchanged. Output
-// provides size(), read(offset, count) returning a std::vector<char>, and write(offset, bytes). Returns whether the
-// output changed.
-template <typename Output> bool scrub(Output &output) {
-    const std::uint64_t size = output.size();
-    if (size < SELFMAG || std::string_view(readBytes(output, 0, SELFMAG).data(), SELFMAG) != ELFMAG) {
-        // E.g. a host linker script, from -ghls.
-        if (auto contents = readBytes(output, 0, size); blankHashes(contents))
-            throw Error("the output isn't an ELF file, but refers to the Nix store");
-        return false;
-    }
-    const auto ehdr = readValue<Elf64_Ehdr>(output, 0);
-    if (ehdr.e_ident[EI_CLASS] != ELFCLASS64 || ehdr.e_ident[EI_DATA] != ELFDATA2LSB ||
-        ehdr.e_shentsize != sizeof(Elf64_Shdr))
-        throw Error("the output isn't a 64-bit little-endian ELF file");
-    // With many sections, the number of sections and the index of the section names are in the first section header.
-    const auto first = readValue<Elf64_Shdr>(output, ehdr.e_shoff);
-    const std::uint64_t count = ehdr.e_shnum != 0 ? ehdr.e_shnum : first.sh_size;
-    const std::uint64_t namesIndex = ehdr.e_shstrndx != SHN_XINDEX ? ehdr.e_shstrndx : first.sh_link;
-    // Reading the first section header checked that e_shoff is within the output.
-    if (ehdr.e_shoff == 0 || count > (size - ehdr.e_shoff) / sizeof(Elf64_Shdr) || namesIndex >= count)
-        throw Error("the output is a malformed ELF file");
-    const auto section = [&](std::uint64_t i) {
-        return readValue<Elf64_Shdr>(output, ehdr.e_shoff + i * sizeof(Elf64_Shdr));
-    };
-    const auto namesHeader = section(namesIndex);
-    const auto namesBytes = readBytes(output, namesHeader.sh_offset, namesHeader.sh_size);
-    const std::string_view names(namesBytes.data(), namesBytes.size());
-
-    bool changed = false;
-    for (std::uint64_t i = 0; i < count; i++) {
-        const auto shdr = section(i);
-        if (shdr.sh_name >= names.size()) throw Error("the output is a malformed ELF file");
-        if (shdr.sh_type == SHT_NOBITS || !names.substr(shdr.sh_name).starts_with(".note.nv.tkinfo\0"sv)) continue;
-        auto contents = readBytes(output, shdr.sh_offset, shdr.sh_size);
-        if (blankHashes(contents)) {
-            output.write(shdr.sh_offset, contents);
-            changed = true;
-        }
-    }
-    return changed;
-}
-
-#ifdef NVLINK_WRAPPER_NO_MAIN
-
-// An output in memory, e.g. for a fuzzer.
-struct Buffer {
-    std::span<char> bytes;
-    std::uint64_t size() const { return bytes.size(); }
-    std::vector<char> read(std::uint64_t off, std::uint64_t n) const {
-        const auto part = bytes.subspan(off, n);
-        return {part.begin(), part.end()};
-    }
-    void write(std::uint64_t off, std::span<const char> data) { std::ranges::copy(data, bytes.begin() + off); }
-};
-
-bool scrub(std::span<char> bytes) {
-    Buffer buffer{bytes};
-    return scrub(buffer);
-}
-
-#else
-
-// The output file, read and written in place.
-class File {
-  public:
-    explicit File(const std::string &path) : path_(path), fd_(open(path.c_str(), O_RDWR | O_CLOEXEC)) {
-        struct stat info{};
-        if (fd_ < 0 || fstat(fd_, &info) != 0) fail("cannot open");
-        size_ = static_cast<std::uint64_t>(info.st_size);
-    }
-    File(const File &) = delete;
-    File &operator=(const File &) = delete;
-    ~File() {
-        if (fd_ >= 0) static_cast<void>(::close(fd_));
-    }
-
-    std::uint64_t size() const { return size_; }
-
-    std::vector<char> read(std::uint64_t off, std::uint64_t n) const {
-        std::vector<char> bytes(n);
-        for (std::uint64_t done = 0; done < n;) {
-            const ssize_t got = pread(fd_, bytes.data() + done, n - done, static_cast<off_t>(off + done));
-            if (got < 0 && errno == EINTR) continue;
-            if (got <= 0) fail("cannot read");
-            done += static_cast<std::uint64_t>(got);
-        }
-        return bytes;
-    }
-
-    void write(std::uint64_t off, std::span<const char> bytes) {
-        for (std::uint64_t done = 0; done < bytes.size();) {
-            const ssize_t put = pwrite(fd_, bytes.data() + done, bytes.size() - done, static_cast<off_t>(off + done));
-            if (put < 0 && errno == EINTR) continue;
-            if (put <= 0) fail("cannot write");
-            done += static_cast<std::uint64_t>(put);
-        }
-    }
-
-    void close() {
-        const int fd = std::exchange(fd_, -1);
-        if (::close(fd) != 0 && errno != EINTR) fail("cannot write");
-    }
-
-  private:
-    [[noreturn]] void fail(std::string_view what) const {
-        throw Error(std::string(what) + " " + path_ + ": " + std::strerror(errno));
-    }
-
-    std::string path_;
-    int fd_;
-    std::uint64_t size_ = 0;
-};
-
-// Returns the real nvlink, next to the wrapper wherever the wrapper is installed, copied, or linked from.
-std::string wrapped() {
-    std::error_code error;
-    const auto self = std::filesystem::read_symlink("/proc/self/exe", error);
-    if (error) throw Error("cannot find the wrapper: " + error.message());
-    return self.parent_path() / ".nvlink-wrapped";
-}
-
-// Whether the wrapper is in the foreground process group of its controlling terminal.
-bool inForeground() {
-    const int tty = open("/dev/tty", O_RDONLY | O_NOCTTY | O_CLOEXEC);
-    if (tty < 0) return false;
-    const bool foreground = tcgetpgrp(tty) == getpgrp();
-    static_cast<void>(::close(tty));
-    return foreground;
-}
-
-// Runs the real nvlink with argv and returns its wait status.
-int run(const std::string &nvlink, char **argv) {
-    // An ignored SIGCHLD, which is inherited, would let the kernel reap nvlink without telling the wrapper.
-    static_cast<void>(std::signal(SIGCHLD, SIG_DFL));
-    // Receive the signals to forward, and SIGCHLD, synchronously rather than in a handler.
-    sigset_t signals;
-    sigset_t original;
-    sigemptyset(&signals);
-    for (const int sig : {SIGHUP, SIGINT, SIGQUIT, SIGTERM, SIGUSR1, SIGUSR2, SIGCHLD}) sigaddset(&signals, sig);
-    sigprocmask(SIG_BLOCK, &signals, &original);
-
-    // In the foreground of a terminal, nvlink stays in the wrapper's process group, so that it receives the signals
-    // from the terminal itself and the wrapper doesn't forward them. Otherwise nvlink gets a process group of its own,
-    // so that a signal sent to the wrapper's process group (e.g. by timeout) reaches nvlink once, by being forwarded.
-    const bool foreground = inForeground();
-    const pid_t parent = getpid();
-    const pid_t child = fork();
-    if (child < 0) throw Error("fork: "s + std::strerror(errno));
-    if (child == 0) {
-        // Don't outlive the wrapper.
-        if (prctl(PR_SET_PDEATHSIG, SIGKILL) != 0 || getppid() != parent) _exit(127);
-        if (!foreground && setpgid(0, 0) != 0) _exit(127);
-        sigprocmask(SIG_SETMASK, &original, nullptr);
-        // Keep argv[0], whose basename nvlink records as the tool name.
-        execv(nvlink.c_str(), argv);
-        std::cerr << "nvlink wrapper: error: execv " << nvlink << ": " << std::strerror(errno) << '\n';
-        _exit(127);
-    }
-
-    for (;;) {
-        siginfo_t info;
-        if (sigwaitinfo(&signals, &info) < 0) continue; // EINTR
-        if (info.si_signo != SIGCHLD) {
-            if (!foreground || info.si_code != SI_KERNEL) kill(child, info.si_signo);
-            continue;
-        }
-        int status = 0;
-        if (waitpid(child, &status, WNOHANG) == child) {
-            sigprocmask(SIG_SETMASK, &original, nullptr);
-            return status;
-        }
-    }
-}
-
-#endif
-
-} // namespace
-
-#ifndef NVLINK_WRAPPER_NO_MAIN
-
-int main(int argc, char **argv) {
-    std::optional<std::string> output;
-    bool written = false;
-    try {
-        const std::string nvlink = wrapped();
-        const auto args = std::span(argv, static_cast<std::size_t>(argc)).subspan(1);
-        output = findOutput(std::vector<std::string>(args.begin(), args.end()));
-
-        // The output is read back after nvlink writes it, so it can't be a pipe or a device.
-        struct stat before{};
-        const bool existed = output && stat(output->c_str(), &before) == 0;
-        if (existed && !S_ISREG(before.st_mode)) throw Error(*output + " is not a regular file");
-
-        const int status = run(nvlink, argv);
-        if (WIFSIGNALED(status)) {
-            // Terminate with the same signal.
-            static_cast<void>(std::signal(WTERMSIG(status), SIG_DFL));
-            static_cast<void>(std::raise(WTERMSIG(status)));
-            return 128 + WTERMSIG(status);
-        }
-        if (WEXITSTATUS(status) != 0) return WEXITSTATUS(status);
-        if (!output) return 0; // e.g. --version
-
-        // Touch only what nvlink wrote: if the wrapper and nvlink disagree on the output, fail rather than leak.
-        struct stat after{};
-        const auto same = [](const timespec &a, const timespec &b) {
-            return a.tv_sec == b.tv_sec && a.tv_nsec == b.tv_nsec;
-        };
-        if (stat(output->c_str(), &after) != 0 || !S_ISREG(after.st_mode) ||
-            (existed && after.st_ino == before.st_ino && same(after.st_mtim, before.st_mtim) &&
-             same(after.st_ctim, before.st_ctim)))
-            throw Error("nvlink didn't write " + *output);
-
-        written = true;
-        File file(*output);
-        scrub(file);
-        file.close();
-        return 0;
-    } catch (const std::exception &e) {
-        std::cerr << "nvlink wrapper: error: " << e.what() << '\n';
-        // Don't leave behind an output which looks complete.
-        if (written) static_cast<void>(std::remove(output->c_str()));
-        return 1;
-    }
-}
-
-#endif
diff --git a/pkgs/development/cuda-modules/packages/cuda_nvcc/nvlink-wrapper.nix b/pkgs/development/cuda-modules/packages/cuda_nvcc/nvlink-wrapper.nix
index 048eb9e25764..ee5b81889bea 100644
--- a/pkgs/development/cuda-modules/packages/cuda_nvcc/nvlink-wrapper.nix
+++ b/pkgs/development/cuda-modules/packages/cuda_nvcc/nvlink-wrapper.nix
@@ -10,16 +10,15 @@ stdenv.mkDerivation {
 
   name = "nvlink-wrapper";
 
-  src = ./nvlink-wrapper.cpp;
+  src = ./wrappers;
 
-  dontUnpack = true;
   dontConfigure = true;
 
   # NOTE: libstdc++ is linked statically, as nvlink doesn't use it and may run with an incompatible one on
   # LD_LIBRARY_PATH (e.g. from JAX).
   buildPhase = ''
     runHook preBuild
-    "$CXX" -std=c++23 -O2 -Wall -Wextra -static-libstdc++ -static-libgcc "$src" -o nvlink-wrapper
+    "$CXX" -std=c++23 -O2 -Wall -Wextra -static-libstdc++ -static-libgcc nvlink-wrapper.cpp -o nvlink-wrapper
     runHook postBuild
   '';
 
diff --git a/pkgs/development/cuda-modules/packages/cuda_nvcc/package.nix b/pkgs/development/cuda-modules/packages/cuda_nvcc/package.nix
index 55d288f82b7d..0dde9d901e42 100644
--- a/pkgs/development/cuda-modules/packages/cuda_nvcc/package.nix
+++ b/pkgs/development/cuda-modules/packages/cuda_nvcc/package.nix
@@ -11,7 +11,6 @@
   glibc,
   lib,
   libnvvm,
-  makeBinaryWrapper,
 }:
 buildRedist (finalAttrs: {
   redistName = "cuda";
@@ -26,10 +25,6 @@ buildRedist (finalAttrs: {
   # The nvcc and cicc binaries contain hard-coded references to /usr
   allowFHSReferences = true;
 
-  nativeBuildInputs = [
-    makeBinaryWrapper
-  ];
-
   # Entries here will be in nativeBuildInputs when cuda_nvcc is in nativeBuildInputs
   propagatedBuildInputs = [ setupCudaHook ];
 
@@ -162,11 +157,14 @@ buildRedist (finalAttrs: {
         # Fix a compatible backend compiler
         compiler-bindir = ${backendStdenv.cc}/bin
         EOF
-
-        nixLog "wrapping nvcc to add backendStdenv.cc to its PATH"
-        wrapProgramBinary \
-          "''${!outputBin:?}/bin/nvcc" \
-          --prefix PATH : ${lib.makeBinPath [ backendStdenv.cc ]}
+      ''
+      # nvcc fails without the host compiler on PATH, and it names its intermediate files and some symbols after its
+      # process ID, which makes its output differ from build to build. See README.md.
+      # NOTE: The wrapper is copied rather than linked, so that cuda_nvcc doesn't refer to it.
+      + ''
+        nixLog "wrapping nvcc to add backendStdenv.cc to its PATH and to make its output reproducible"
+        mv --verbose "''${!outputBin:?}/bin/nvcc" "''${!outputBin:?}/bin/.nvcc-wrapped"
+        install --mode=0755 "${finalAttrs.passthru.nvccWrapper}/bin/nvcc-wrapper" "''${!outputBin:?}/bin/nvcc"
       ''
       # nvlink records its command line, including the library and NVVM directories in the Nix store, in the cubins it
       # writes. See README.md.
@@ -264,6 +262,10 @@ buildRedist (finalAttrs: {
   ];
 
   passthru = {
+    nvccWrapper = callPackage ./nvcc-wrapper.nix {
+      compilerBindir = "${backendStdenv.cc}/bin";
+      frandomSeed = cudaAtLeast "12.9";
+    };
     nvlinkWrapper = callPackage ./nvlink-wrapper.nix { };
     gpuCheck = callPackage ./gpu-check.nix { cuda_nvcc = finalAttrs.finalPackage; };
     tests = callPackages ./tests.nix { cuda_nvcc = finalAttrs.finalPackage; };
diff --git a/pkgs/development/cuda-modules/packages/cuda_nvcc/tests.nix b/pkgs/development/cuda-modules/packages/cuda_nvcc/tests.nix
index 3af567253c96..014ae7b18fb5 100644
--- a/pkgs/development/cuda-modules/packages/cuda_nvcc/tests.nix
+++ b/pkgs/development/cuda-modules/packages/cuda_nvcc/tests.nix
@@ -14,7 +14,7 @@
   python3,
   testers,
 }:
-# Tests for the nvlink wrapper; see README.md.
+# Tests for the nvcc and nvlink wrappers; see README.md.
 let
   # nvlink records its command line from CUDA 12.8 for some architectures, including sm_100, and from CUDA 13 for all.
   # The tests link programs without running them, so they use one of those architectures.
@@ -23,6 +23,9 @@ let
 
   cudadevrtDir = "${lib.getOutput "static" cuda_cudart}/lib";
 
+  # Whether the nvcc wrapper passes --frandom-seed. nvcc has that option from CUDA 12.9.
+  seeds = cudaAtLeast "12.9";
+
   helpers = ''
     # Prints the command line recorded in each note written by nvlink.
     nvlinkOptions() {
@@ -61,6 +64,16 @@ let
         exit 1
       fi
     }
+
+    # For the tests which run a wrapper next to a stand-in for the tool it wraps (tests/fake-tool).
+    status() { "$@" && echo 0 || echo $?; }
+    signal() { python3 ${./tests/signal.py} "$@"; }
+    expect() {
+      if [[ $1 != "$2" ]]; then
+        nixErrorLog "$3: expected $2, got $1"
+        exit 1
+      fi
+    }
   '';
 
   mkTest =
@@ -88,6 +101,7 @@ let
         cp ${./tests/kernel.cu} kernel.cu
         cp ${./tests/caller.cu} caller.cu
         cp ${./tests/answer.cu} answer.cu
+        cp ${./tests/templates.cu} templates.cu
         cp ${./gpu-check.cu} gpu-check.cu
       ''
       + helpers
@@ -113,6 +127,265 @@ let
     };
 in
 {
+  # nvcc writes the same objects and programs when it runs again.
+  nvcc-reproducible = mkTest "nvcc-reproducible" ''
+    # Runs a command twice and compares the two outputs.
+    twice() {
+      local output="$1"
+      shift
+      "$@" -o "$output"
+      mv "$output" first
+      "$@" -o "$output"
+      if ! cmp first "$output"; then
+        nixErrorLog "$* wrote a different $output the second time"
+        exit 1
+      fi
+    }
+    twice kernel.o nvcc -arch="$arch" -c kernel.cu
+    twice debug.o nvcc -arch="$arch" -g -c kernel.cu
+    twice relocatable.o nvcc -arch="$arch" -rdc=true -c caller.cu
+    # CMake compiles sources that are not named *.cu in this way.
+    cp kernel.cu kernel.cpp
+    twice language.o nvcc -arch="$arch" -x cu -c kernel.cpp
+    # Without -c, the objects are intermediate files as well.
+    twice result nvcc -arch="$arch" kernel.cu
+    # CMake can pass the arguments in an options file.
+    echo "-arch=$arch -c kernel.cu" > compile.optf
+    twice options.o nvcc -optf compile.optf
+    ${lib.optionalString seeds ''twice templates.o nvcc -arch="$arch" -c templates.cu''}
+
+    # Without --keep, nvcc names its intermediate files tmpxft_<pid>_...
+    if grep --text --fixed-strings tmpxft ./*.o result; then
+      nixErrorLog "an output contains the name of a temporary file"
+      exit 1
+    fi
+
+    # nvcc without the wrapper must still write different objects. If it does not, the wrapper is no longer needed.
+    for source in kernel.cu ${lib.optionalString seeds "templates.cu"}; do
+      (exec -a nvcc ${cuda_nvcc}/bin/.nvcc-wrapped -arch="$arch" -c "$source" -o unwrapped-1.o)
+      (exec -a nvcc ${cuda_nvcc}/bin/.nvcc-wrapped -arch="$arch" --keep --keep-dir "$(mktemp -d)" -c "$source" \
+        -o unwrapped-2.o)
+      (exec -a nvcc ${cuda_nvcc}/bin/.nvcc-wrapped -arch="$arch" --keep --keep-dir "$(mktemp -d)" -c "$source" \
+        -o unwrapped-3.o)
+      if cmp --silent unwrapped-1.o unwrapped-2.o; then
+        nixErrorLog "expected nvcc to name the object of $source after a temporary file"
+        exit 1
+      fi
+      if ${lib.boolToString seeds} && [[ $source == templates.cu ]] && cmp --silent unwrapped-2.o unwrapped-3.o; then
+        nixErrorLog "expected nvcc to name the symbols of $source after its process ID"
+        exit 1
+      fi
+    done
+
+    # The wrapper removes the directory in which nvcc kept the intermediate files.
+    if [[ -n $(find "$TMPDIR" -maxdepth 1 -name 'nvcc-keep-*') ]]; then
+      nixErrorLog "the wrapper left a directory in $TMPDIR"
+      exit 1
+    fi
+  '';
+
+  # The cases in which the wrapper does not override the caller, with the real nvcc.
+  nvcc-options = mkTest "nvcc-options" ''
+    # Two sources with the same name cannot share a directory for their intermediate files. Without -c, their objects
+    # are in that directory too.
+    mkdir a b
+    echo 'int a() { return 1; }' > a/same.cu
+    echo 'int a(); int main() { return a(); }' > b/same.cu
+    nvcc -arch="$arch" a/same.cu b/same.cu -o result
+
+    # nvcc uses the directory that the caller passes, and the wrapper does not remove it. CMake depends on this when
+    # it identifies nvcc.
+    mkdir kept
+    nvcc -arch="$arch" --keep --keep-dir kept -c kernel.cu -o kernel.o
+    [[ -e kept/kernel.ptx ]]
+    nvcc -arch="$arch" -rdc=true --keep -c caller.cu -o caller.o
+    [[ -e caller.ptx ]]
+    NVCC_APPEND_FLAGS="--keep --keep-dir=kept" nvcc -arch="$arch" -c answer.cu -o answer.o
+    [[ -e kept/answer.ptx ]]
+    rm kept/kernel.ptx
+    echo "--keep --keep-dir kept" > keep.optf
+    nvcc -arch="$arch" -optf keep.optf -c kernel.cu -o kernel.o
+    [[ -e kept/kernel.ptx ]]
+    ${lib.optionalString seeds ''
+      # nvcc uses the seed that the caller passes.
+      nvcc -arch="$arch" --frandom-seed=1 -c templates.cu -o seed-1.o
+      nvcc -arch="$arch" --frandom-seed=2 -c templates.cu -o seed-2.o
+      NVCC_PREPEND_FLAGS=--frandom-seed=1 nvcc -arch="$arch" -c templates.cu -o seed-3.o
+      if cmp --silent seed-1.o seed-2.o || ! cmp seed-1.o seed-3.o; then
+        nixErrorLog "expected the seed passed to nvcc to be used"
+        exit 1
+      fi
+    ''}
+
+    # The wrapper exits with the status of nvcc, and removes the directory when nvcc fails too.
+    echo 'syntax error' > broken.cu
+    expected=0
+    (exec -a nvcc ${cuda_nvcc}/bin/.nvcc-wrapped -arch="$arch" -c broken.cu -o broken.o) || expected=$?
+    status=0
+    nvcc -arch="$arch" -c broken.cu -o broken.o || status=$?
+    if [[ $expected == 0 || $status != "$expected" ]]; then
+      nixErrorLog "expected nvcc to exit with its status ($expected), got $status"
+      exit 1
+    fi
+
+    # A configure check can pass an output that is not in a writable directory.
+    nvcc -arch="$arch" -c kernel.cu -o /dev/null
+
+    nvcc --version
+    nvcc -arch="$arch" -E kernel.cu > /dev/null
+
+    if [[ -n $(find "$TMPDIR" -maxdepth 1 -name 'nvcc-keep-*') ]]; then
+      nixErrorLog "the wrapper left a directory in $TMPDIR"
+      exit 1
+    fi
+  '';
+
+  # The installed nvcc wrapper with a stand-in for nvcc next to it: the options it adds, and how it runs nvcc.
+  nvcc-wrapper =
+    (mkTest "nvcc-wrapper" ''
+      cp ${cuda_nvcc}/bin/nvcc nvcc
+      cp ${./tests/fake-tool} .nvcc-wrapped
+      chmod +w nvcc
+      chmod +x .nvcc-wrapped
+      patchShebangs .nvcc-wrapped
+      mkdir alone
+      cp nvcc alone/nvcc
+      export FAKE_LOG=$PWD/log
+      touch source.cu
+      mkdir a b
+      touch a/same.cu b/same.cu
+
+      # Prints the arguments that nvcc received.
+      arguments() { sed '/^FAKE_ENV=/,$d' "$FAKE_LOG" | tr '\n' ' '; }
+      # Runs the wrapper and prints the arguments that nvcc received.
+      received() {
+        FAKE=exit FAKE_STATUS=0 ./nvcc "$@"
+        arguments
+      }
+      leftover() { find "$TMPDIR" -maxdepth 1 -name 'nvcc-keep-*' | wc -l; }
+
+      # The wrapper adds its options before those of the caller. The seed and the directory have the same hash, which
+      # depends on the arguments and on the working directory only.
+      FAKE=exit FAKE_STATUS=0 ./nvcc -c source.cu -o source.o
+      keepDir="$(sed -n 's/^--keep-dir=//p' log)"
+      id="''${keepDir##*-}"
+      [[ $keepDir == "$TMPDIR"/nvcc-keep-* && $id =~ ^[0-9a-f]{16}$ ]]
+      seed=${lib.optionalString seeds ''"--frandom-seed=$id "''}
+      keep="--keep --keep-dir=$keepDir "
+      expect "$(arguments)" "$seed$keep-c source.cu -o source.o " "the arguments for a source file"
+      expect "$(received -c source.cu -o source.o)" "$seed$keep-c source.cu -o source.o " "the arguments the second time"
+      if [[ $(received -c source.cu -o other.o) == *"$id"* ]] ||
+        [[ $(cd a && FAKE=exit FAKE_STATUS=0 ../nvcc -c ../source.cu -o source.o && arguments) == *"$id"* ]]; then
+        nixErrorLog "expected another hash for other arguments and for another directory"
+        exit 1
+      fi
+      # Without a source file, the wrapper adds nothing.
+      expect "$(received source.o -o program)" "source.o -o program " "the arguments for a link"
+      expect "$(received --version)" "--version " "the arguments without a file"
+
+      # The caller's options are kept, whether they are arguments, in an options file, or in the environment.
+      for option in --keep -keep --save-temps --keep-dir=kept -keep-dir=kept --objdir-as-tempdir; do
+        expect "$(received "$option" -c source.cu | sed 's/^--frandom-seed=[^ ]* //')" "$option -c source.cu " \
+          "the arguments with $option"
+      done
+      for option in --frandom-seed=1 "-frandom-seed 1"; do
+        # shellcheck disable=SC2086
+        expect "$(received $option -c source.cu | sed 's/^--keep --keep-dir=[^ ]* //')" "$option -c source.cu " \
+          "the arguments with $option"
+      done
+      echo '-c "source.cu"' > source.optf
+      echo '-optf source.optf --keep' > nested.optf
+      [[ $(received -optf source.optf) == *"--keep --keep-dir="*"-optf source.optf " ]]
+      [[ $(received --options-file=empty.optf,,source.optf) != *"--keep "* ]]
+      expect "$(received -optf nested.optf | grep -c -e '--keep')" 0 "the directories added with --keep in an options file"
+      expect "$(NVCC_APPEND_FLAGS="-O2 --keep-dir=kept" received -c source.cu | grep -c -e '--keep')" 0 \
+        "the directories added with --keep-dir in NVCC_APPEND_FLAGS"
+      expect "$(NVCC_PREPEND_FLAGS="--frandom-seed=1" received -c source.cu | grep -c -e '--frandom-seed')" 0 \
+        "the seeds added with --frandom-seed in NVCC_PREPEND_FLAGS"
+      # Two source files with the same name would overwrite each other's intermediate files.
+      expect "$(received a/same.cu b/same.cu | grep -c -e '--keep')" 0 "the directories added for sources with the same name"
+      # The wrapper leaves the arguments as they are when it can't read them; nvcc reports the error.
+      echo '-c "source.cu' > unterminated.optf
+      echo '-optf self.optf' > self.optf
+      expect "$(received -optf unterminated.optf -c source.cu)" "-optf unterminated.optf -c source.cu " \
+        "the arguments with an options file which ends in a quotation"
+      expect "$(received -optf self.optf -c source.cu)" "-optf self.optf -c source.cu " \
+        "the arguments with an options file which includes itself"
+      expect "$(received -c source.cu -optf)" "-c source.cu -optf " "the arguments with -optf missing its value"
+      # The wrapper doesn't read an options file which is a pipe, as nvcc would then find it empty.
+      mkfifo pipe.optf
+      echo '-c source.cu' > pipe.optf &
+      expect "$(received -optf pipe.optf)" "-optf pipe.optf " "the arguments with an options file which is a pipe"
+      expect "$(timeout 10 cat pipe.optf)" "-c source.cu" "the contents of the pipe after the wrapper ran"
+      wait
+      rm pipe.optf
+      # The wrapper doesn't use a directory which isn't its own.
+      ln -s "$PWD/a" "$keepDir"
+      expect "$(received -c source.cu -o source.o | grep -c -e '--keep')" 0 "the directories added when it is a link"
+      rm "$keepDir"
+
+      # The directory exists while nvcc runs, only for the user, and is removed afterwards.
+      rm -f log*
+      FAKE="wait" ./nvcc -c source.cu -o source.o &
+      until [[ -e log.ready ]]; do sleep 0.05; done
+      expect "$(stat -c %a "$keepDir")" 700 "the mode of the directory"
+      wait
+      expect "$(leftover)" 0 "the directories left"
+
+      # Exit statuses, arguments, and the environment are passed through, and the directory is removed.
+      expect "$(FAKE=exit FAKE_STATUS=3 status ./nvcc -c source.cu)" 3 "nvcc's exit status"
+      expect "$(FAKE=exit FAKE_STATUS=3 status ./nvcc --version)" 3 "nvcc's exit status without a source file"
+      FAKE=exit FAKE_STATUS=0 FAKE_ENV="a b" ./nvcc "x y" "" -c source.cu --keep
+      # Outside the foreground of a terminal, as here, nvcc runs in a process group of its own when the wrapper waits
+      # for it.
+      expect "$(sed -n '/^x y$/,$p' log | grep -v -e '^pid=' -e '^group=')" $'x y\n\n-c\nsource.cu\n--keep\nFAKE_ENV=a b' \
+        "nvcc's arguments and environment"
+      FAKE=exit FAKE_STATUS=0 ./nvcc -c source.cu
+      expect "$(sed -n 's/^group=//p' log)" own "nvcc's process group"
+      expect "$(status ./alone/nvcc -c source.cu)" 127 "the exit status without .nvcc-wrapped next to the wrapper"
+      expect "$(status ./alone/nvcc --version)" 127 "the exit status without .nvcc-wrapped and without a source file"
+      # The wrapper finds nvcc next to itself rather than to the link it was run through.
+      mkdir linked
+      ln -s ../nvcc linked/nvcc
+      expect "$(FAKE=exit FAKE_STATUS=4 status ./linked/nvcc -c source.cu)" 4 "nvcc's exit status through a symbolic link"
+      expect "$(leftover)" 0 "the directories left"
+
+      # If nvcc is killed by a signal, so is the wrapper, after it removed the directory.
+      expect "$(FAKE=kill FAKE_SIGNAL=TERM signal none - ./nvcc -c source.cu)" -15 "how the wrapper exits when nvcc is killed"
+      expect "$(leftover)" 0 "the directories left"
+
+      # Signals sent to the wrapper, or to its process group, are forwarded to nvcc once, and the wrapper removes the
+      # directory when nvcc exits.
+      for sig in INT TERM group:TERM; do
+        rm -f log*
+        expect "$(FAKE="wait" signal "$sig" log.ready ./nvcc -c source.cu)" 0 "the exit status after $sig"
+        expect "$(grep -c "received ''${sig#group:}" log)" 1 "$sig received by nvcc"
+        expect "$(leftover)" 0 "the directories left"
+      done
+      rm -f log*
+      expect "$(FAKE="wait" signal ctrl-c log.ready ./nvcc -c source.cu)" 0 "the exit status after Ctrl-C"
+      expect "$(grep -c "received INT" log)" 1 "SIGINT received by nvcc after Ctrl-C"
+      expect "$(sed -n 's/^group=//p' log)" shared "nvcc's process group in the foreground of a terminal"
+
+      # nvcc doesn't outlive the wrapper. The directory is left, and the next run uses and removes it.
+      rm -f log*
+      expect "$(FAKE="sleep" signal KILL log.ready ./nvcc -c source.cu -o source.o)" -9 "how the wrapper exits when killed"
+      for _ in $(seq 50); do
+        kill -0 "$(sed -n 's/^pid=//p' log)" 2> /dev/null || break
+        sleep 0.1
+      done
+      if kill -0 "$(sed -n 's/^pid=//p' log)" 2> /dev/null; then
+        nixErrorLog "nvcc outlived the wrapper"
+        exit 1
+      fi
+      expect "$(leftover)" 1 "the directories left by a wrapper which was killed"
+      expect "$(received -c source.cu -o source.o)" "$seed$keep-c source.cu -o source.o " "the arguments with the directory left"
+      expect "$(leftover)" 0 "the directories left"
+    '').overrideAttrs
+      (prevAttrs: {
+        nativeBuildInputs = prevAttrs.nativeBuildInputs ++ [ python3 ];
+      });
+
   # nvcc runs nvlink for a whole-program link, even without -rdc.
   nvcc-whole-program = mkTest "nvcc-whole-program" ''
     nvcc -arch="$arch" kernel.cu -o result
@@ -265,7 +538,7 @@ in
   wrapper =
     (mkTest "wrapper" ''
       cp ${cuda_nvcc}/bin/nvlink nvlink
-      cp ${./tests/fake-nvlink} .nvlink-wrapped
+      cp ${./tests/fake-tool} .nvlink-wrapped
       chmod +w nvlink
       chmod +x .nvlink-wrapped
       patchShebangs .nvlink-wrapped
@@ -273,15 +546,6 @@ in
       cp nvlink alone/nvlink
       export FAKE_LOG=$PWD/log
 
-      status() { "$@" && echo 0 || echo $?; }
-      signal() { python3 ${./tests/signal.py} "$@"; }
-      expect() {
-        if [[ $1 != "$2" ]]; then
-          nixErrorLog "$3: expected $2, got $1"
-          exit 1
-        fi
-      }
-
       # Exit statuses, arguments, and the environment are passed through.
       expect "$(FAKE=exit FAKE_STATUS=3 status ./nvlink)" 3 "nvlink's exit status"
       FAKE=exit FAKE_STATUS=0 FAKE_ENV="a b" ./nvlink "x y" ""
diff --git a/pkgs/development/cuda-modules/packages/cuda_nvcc/tests/fake-nvlink b/pkgs/development/cuda-modules/packages/cuda_nvcc/tests/fake-nvlink
deleted file mode 100755
index ede7470e4572..000000000000
--- a/pkgs/development/cuda-modules/packages/cuda_nvcc/tests/fake-nvlink
+++ /dev/null
@@ -1,30 +0,0 @@
-#!/usr/bin/env bash
-# A stand-in for nvlink, run by the wrapper: records its arguments and environment in $FAKE_LOG, then acts as $FAKE asks.
-: "${FAKE:?}" "${FAKE_LOG:?}"
-# Whether it shares the process group of its parent, the wrapper.
-read -r _ _ _ _ group _ < "/proc/$$/stat"
-read -r _ _ _ _ parentGroup _ < "/proc/$PPID/stat"
-[[ $group == "$parentGroup" ]] && group=shared || group=own
-printf '%s\n' "$@" "FAKE_ENV=${FAKE_ENV-unset}" "pid=$$" "group=$group" > "$FAKE_LOG"
-case "$FAKE" in
-  exit) exit "$FAKE_STATUS" ;;
-  kill) kill -s "$FAKE_SIGNAL" $$ ;;
-  # Writes $FAKE_CONTENTS to the output, the argument after -o, and exits with $FAKE_STATUS.
-  write)
-    while [[ $1 != -o ]]; do shift; done
-    cp "$FAKE_CONTENTS" "$2"
-    exit "${FAKE_STATUS:-0}" ;;
-  # Records the signals it receives for a while.
-  wait)
-    for sig in HUP INT QUIT TERM USR1 USR2; do
-      # shellcheck disable=SC2064
-      trap "echo received $sig >> '$FAKE_LOG'" "$sig"
-    done
-    touch "$FAKE_LOG.ready"
-    for _ in $(seq 20); do sleep 0.1; done ;;
-  # Waits in a new session, outside of the terminal's process group.
-  detached) FAKE="wait" exec python3 -c 'import os, sys; os.setsid(); os.execv(sys.argv[1], sys.argv[1:])' "$0" ;;
-  # Sleeps without holding on to the output of the command running the wrapper.
-  sleep) touch "$FAKE_LOG.ready"; exec sleep 60 > /dev/null 2>&1 ;;
-  *) echo "fake-nvlink: unknown FAKE=$FAKE" >&2; exit 99 ;;
-esac
diff --git a/pkgs/development/cuda-modules/packages/cuda_nvcc/tests/fake-tool b/pkgs/development/cuda-modules/packages/cuda_nvcc/tests/fake-tool
new file mode 100755
index 000000000000..ab1b37b7e4b8
--- /dev/null
+++ b/pkgs/development/cuda-modules/packages/cuda_nvcc/tests/fake-tool
@@ -0,0 +1,30 @@
+#!/usr/bin/env bash
+# A stand-in for nvcc or nvlink, run by its wrapper: records its arguments and environment in $FAKE_LOG, then acts as $FAKE asks.
+: "${FAKE:?}" "${FAKE_LOG:?}"
+# Whether it shares the process group of its parent, the wrapper.
+read -r _ _ _ _ group _ < "/proc/$$/stat"
+read -r _ _ _ _ parentGroup _ < "/proc/$PPID/stat"
+[[ $group == "$parentGroup" ]] && group=shared || group=own
+printf '%s\n' "$@" "FAKE_ENV=${FAKE_ENV-unset}" "pid=$$" "group=$group" > "$FAKE_LOG"
+case "$FAKE" in
+  exit) exit "$FAKE_STATUS" ;;
+  kill) kill -s "$FAKE_SIGNAL" $$ ;;
+  # Writes $FAKE_CONTENTS to the output, the argument after -o, and exits with $FAKE_STATUS.
+  write)
+    while [[ $1 != -o ]]; do shift; done
+    cp "$FAKE_CONTENTS" "$2"
+    exit "${FAKE_STATUS:-0}" ;;
+  # Records the signals it receives for a while.
+  wait)
+    for sig in HUP INT QUIT TERM USR1 USR2; do
+      # shellcheck disable=SC2064
+      trap "echo received $sig >> '$FAKE_LOG'" "$sig"
+    done
+    touch "$FAKE_LOG.ready"
+    for _ in $(seq 20); do sleep 0.1; done ;;
+  # Waits in a new session, outside of the terminal's process group.
+  detached) FAKE="wait" exec python3 -c 'import os, sys; os.setsid(); os.execv(sys.argv[1], sys.argv[1:])' "$0" ;;
+  # Sleeps without holding on to the output of the command running the wrapper.
+  sleep) touch "$FAKE_LOG.ready"; exec sleep 60 > /dev/null 2>&1 ;;
+  *) echo "fake-tool: unknown FAKE=$FAKE" >&2; exit 99 ;;
+esac
diff --git a/pkgs/development/cuda-modules/packages/cuda_nvcc/tests/templates.cu b/pkgs/development/cuda-modules/packages/cuda_nvcc/tests/templates.cu
new file mode 100644
index 000000000000..d62ab4618205
--- /dev/null
+++ b/pkgs/development/cuda-modules/packages/cuda_nvcc/tests/templates.cu
@@ -0,0 +1,13 @@
+// The only definitions with external linkage in this file are templates. nvcc then puts its process ID into the names
+// of the entities with internal linkage, unless it is given a seed (--frandom-seed).
+
+namespace {
+__device__ __noinline__ int twice(int x) { return 2 * x; }
+} // namespace
+
+template <typename T> __global__ void kernel(T *p) { *p = static_cast<T>(twice(static_cast<int>(*p))); }
+
+template <typename T> void launch(T *p) { kernel<T><<<1, 1>>>(p); }
+
+template void launch<int>(int *);
+template void launch<float>(float *);
diff --git a/pkgs/development/cuda-modules/packages/cuda_nvcc/wrappers/nvcc-wrapper.cpp b/pkgs/development/cuda-modules/packages/cuda_nvcc/wrappers/nvcc-wrapper.cpp
new file mode 100644
index 000000000000..19b4fe7ea721
--- /dev/null
+++ b/pkgs/development/cuda-modules/packages/cuda_nvcc/wrappers/nvcc-wrapper.cpp
@@ -0,0 +1,202 @@
+// Wrapper for nvcc which makes its output reproducible and puts the host compiler on PATH; see README.md. The real nvcc
+// is .nvcc-wrapped, next to the wrapper.
+//
+// NVCC_WRAPPER_COMPILER_BINDIR is the directory of the host compiler. NVCC_WRAPPER_FRANDOM_SEED is 1 if nvcc has
+// --frandom-seed (from CUDA 12.9), else 0.
+
+#include "wrapper.hpp"
+
+#include <algorithm>
+#include <array>
+#include <cerrno>
+#include <csignal>
+#include <cstdint>
+#include <cstdio>
+#include <cstdlib>
+#include <cstring>
+#include <filesystem>
+#include <fstream>
+#include <iostream>
+#include <iterator>
+#include <ranges>
+#include <set>
+#include <span>
+#include <string>
+#include <string_view>
+#include <sys/stat.h>
+#include <sys/types.h>
+#include <sys/wait.h>
+#include <system_error>
+#include <unistd.h>
+#include <vector>
+
+namespace {
+
+using namespace wrapper;
+
+// What the wrapper needs to know about the options and the source files that nvcc is given.
+struct Request {
+    // The caller decides where the intermediate files go.
+    bool keeps = false;
+    // The caller passes a seed.
+    bool seeds = false;
+    // Two source files have the same name. nvcc names the files that it keeps after the source file, and without -c it
+    // keeps the objects in the same directory, so the second object would overwrite the first.
+    bool collides = false;
+    // The names of the source files, without directory and extension.
+    std::set<std::string> stems;
+};
+
+// Returns whether arg is the option name, with one or two dashes, alone or followed by =value.
+bool isOption(std::string_view arg, std::string_view name) {
+    if (!arg.starts_with('-')) return false;
+    arg.remove_prefix(arg.starts_with("--") ? 2 : 1);
+    return arg.starts_with(name) && (arg.size() == name.size() || arg[name.size()] == '=');
+}
+
+// Records in request what args say, including the arguments in options files (comma-separated lists of files of
+// arguments).
+void scan(std::span<const std::string> args, Request &request, int depth = 0) {
+    if (depth == 16) throw Error("options files are nested too deeply");
+    constexpr std::array<std::string_view, 4> keep{"keep", "keep-dir", "save-temps", "objdir-as-tempdir"};
+    constexpr std::array<std::string_view, 8> sources{".cu", ".c", ".cc", ".cxx", ".cpp", ".c++", ".C", ".CPP"};
+    for (std::size_t i = 0; i < args.size(); i++) {
+        const std::string_view arg = args[i];
+        if (std::ranges::any_of(keep, [&](std::string_view name) { return isOption(arg, name); })) {
+            request.keeps = true;
+        } else if (isOption(arg, "frandom-seed")) {
+            request.seeds = true;
+        } else if (isOption(arg, "optf") || isOption(arg, "options-file")) {
+            const auto equals = arg.find('=');
+            if (equals == arg.npos && i + 1 == args.size()) throw Error(args[i] + " is missing its value");
+            const std::string value = equals == arg.npos ? args[++i] : args[i].substr(equals + 1);
+            for (const auto part : std::views::split(value, ',')) {
+                const std::string path(part.begin(), part.end());
+                if (path.empty()) continue;
+                // nvcc reads the options file again, so reading a pipe here would leave it empty for nvcc.
+                struct stat info{};
+                if (stat(path.c_str(), &info) != 0 || !S_ISREG(info.st_mode))
+                    throw Error("options file " + path + " is missing or not a regular file");
+                std::ifstream file(path);
+                if (!file) throw Error("cannot read options file " + path);
+                const std::string contents(std::istreambuf_iterator<char>(file), {});
+                scan(tokenize(contents), request, depth + 1);
+            }
+        } else if (!arg.starts_with('-')) {
+            const std::filesystem::path path(arg);
+            if (std::ranges::find(sources, path.extension().native()) == sources.end()) continue;
+            if (!request.stems.insert(path.stem()).second) request.collides = true;
+        }
+    }
+}
+
+// Returns a hash of the working directory and the arguments, as 16 hexadecimal digits (FNV-1a). It is the same when
+// the same command runs again in the same directory, as in a rebuild, and different for every source file of a build.
+std::string identify(std::span<char *> args) {
+    std::uint64_t hash = 0xcbf29ce484222325;
+    const auto add = [&](std::string_view text) {
+        for (const char c : text) hash = (hash ^ static_cast<unsigned char>(c)) * 0x100000001b3;
+        // Separate the arguments, so that "a" "b" and "ab" differ.
+        hash *= 0x100000001b3;
+    };
+    std::error_code error;
+    add(std::filesystem::current_path(error).native());
+    for (const char *arg : args) add(arg);
+    std::array<char, 17> digits{};
+    static_cast<void>(std::snprintf(digits.data(), digits.size(), "%016llx", static_cast<unsigned long long>(hash)));
+    return digits.data();
+}
+
+// Creates the directory for the intermediate files, which only the user may read, and returns whether nvcc can use it.
+// The directory can be left over from a run that was killed.
+bool createKeepDir(const std::string &dir) {
+    if (mkdir(dir.c_str(), 0700) == 0) return true;
+    struct stat info{};
+    return errno == EEXIST && lstat(dir.c_str(), &info) == 0 && S_ISDIR(info.st_mode) && info.st_uid == geteuid();
+}
+
+} // namespace
+
+int main(int argc, char **argv) {
+    if (argc < 1) return 127;
+    const auto args = std::span(argv, static_cast<std::size_t>(argc)).subspan(1);
+    std::string nvcc;
+    try {
+        nvcc = wrapped(".nvcc-wrapped");
+    } catch (const std::exception &e) {
+        std::cerr << "nvcc wrapper: error: " << e.what() << '\n';
+        return 127;
+    }
+
+    // nvcc fails without the host compiler on PATH, even before it reads compiler-bindir from nvcc.profile.
+    const char *path = std::getenv("PATH");
+    const std::string extended = NVCC_WRAPPER_COMPILER_BINDIR + (path != nullptr && *path != '\0' ? ":"s + path : ""s);
+    static_cast<void>(setenv("PATH", extended.c_str(), 1));
+
+    // The options to add. If the wrapper cannot read the command line, it adds none: nvcc then reports the error.
+    std::vector<std::string> added;
+    std::string keepDir;
+    try {
+        Request request;
+        scan(std::vector<std::string>(args.begin(), args.end()), request);
+        // nvcc also reads options from these variables.
+        for (const char *name : {"NVCC_PREPEND_FLAGS", "NVCC_APPEND_FLAGS"}) {
+            if (const char *flags = std::getenv(name)) {
+                std::vector<std::string> words;
+                // An approximation of how nvcc splits them, which is enough to find the options.
+                for (const auto word : std::views::split(std::string_view(flags), ' '))
+                    if (!word.empty()) words.emplace_back(word.begin(), word.end());
+                scan(words, request);
+            }
+        }
+        // Without a source file there is nothing to compile, e.g. a link of objects or --version.
+        if (!request.stems.empty()) {
+            const std::string id = identify(args);
+            // NVIDIA requires a different seed for every source file.
+            if (NVCC_WRAPPER_FRANDOM_SEED && !request.seeds) added.push_back("--frandom-seed=" + id);
+            if (!request.keeps && !request.collides) {
+                const char *tmp = std::getenv("TMPDIR");
+                // The name must not be random, because it ends up in the debugging information (-g).
+                const std::string dir = (tmp != nullptr && *tmp != '\0' ? tmp : "/tmp") + "/nvcc-keep-"s + id;
+                if (createKeepDir(dir)) {
+                    keepDir = dir;
+                    added.emplace_back("--keep");
+                    added.push_back("--keep-dir=" + dir);
+                }
+            }
+        }
+    } catch (const std::exception &) {
+        added.clear();
+    }
+
+    // The options of the wrapper come first, because nvcc uses the last value of an option. An option of the caller
+    // that the wrapper missed then takes precedence. argv[0] stays, as nvcc reports it as its name.
+    std::vector<char *> command{argv[0]};
+    for (std::string &option : added) command.push_back(option.data());
+    command.insert(command.end(), args.begin(), args.end());
+    command.push_back(nullptr);
+
+    if (keepDir.empty()) {
+        // There is nothing to remove afterwards.
+        execv(nvcc.c_str(), command.data());
+        std::cerr << "nvcc wrapper: error: execv " << nvcc << ": " << std::strerror(errno) << '\n';
+        return 127;
+    }
+
+    int status = 0;
+    try {
+        status = run("nvcc", nvcc, command.data());
+    } catch (const std::exception &e) {
+        std::cerr << "nvcc wrapper: error: " << e.what() << '\n';
+        status = 127 << 8;
+    }
+    std::error_code error;
+    std::filesystem::remove_all(keepDir, error);
+    if (WIFSIGNALED(status)) {
+        // Terminate with the same signal.
+        static_cast<void>(std::signal(WTERMSIG(status), SIG_DFL));
+        static_cast<void>(std::raise(WTERMSIG(status)));
+        return 128 + WTERMSIG(status);
+    }
+    return WEXITSTATUS(status);
+}
diff --git a/pkgs/development/cuda-modules/packages/cuda_nvcc/wrappers/nvlink-wrapper.cpp b/pkgs/development/cuda-modules/packages/cuda_nvcc/wrappers/nvlink-wrapper.cpp
new file mode 100644
index 000000000000..72e699df9edb
--- /dev/null
+++ b/pkgs/development/cuda-modules/packages/cuda_nvcc/wrappers/nvlink-wrapper.cpp
@@ -0,0 +1,267 @@
+// Wrapper for nvlink which removes references to the Nix store from the command line nvlink records in its output; see
+// README.md. The real nvlink is .nvlink-wrapped, next to the wrapper.
+
+#include "wrapper.hpp"
+
+#include <algorithm>
+#include <array>
+#include <cerrno>
+#include <csignal>
+#include <cstdint>
+#include <cstdio>
+#include <cstring>
+#include <elf.h>
+#include <fcntl.h>
+#include <fstream>
+#include <iostream>
+#include <iterator>
+#include <optional>
+#include <ranges>
+#include <span>
+#include <stdexcept>
+#include <string>
+#include <string_view>
+#include <sys/stat.h>
+#include <sys/types.h>
+#include <sys/wait.h>
+#include <unistd.h>
+#include <utility>
+#include <vector>
+
+namespace {
+
+using namespace wrapper;
+
+// Overwrites with e's, as remove-references-to does, each hash of a path in the Nix store (32 characters of Nix's
+// base-32 alphabet, which lacks e), which is what Nix looks for to find references, whatever the spelling of the path.
+// Returns whether text changed.
+bool blankHashes(std::span<char> text) {
+    bool changed = false;
+    std::size_t run = 0;
+    for (std::size_t i = 0; i < text.size(); i++) {
+        run = "0123456789abcdfghijklmnpqrsvwxyz"sv.contains(text[i]) ? run + 1 : 0;
+        if (run == 32) {
+            std::ranges::fill(text.subspan(i - 31, 32), 'e');
+            changed = true;
+            run = 0;
+        }
+    }
+    return changed;
+}
+
+// Returns the output (the last -o), including those in options files (comma-separated lists of files of arguments),
+// which nvcc uses for long command lines. This is the only part of nvlink's interface the wrapper depends on.
+std::optional<std::string> findOutput(std::span<const std::string> args, int depth = 0) {
+    if (depth == 16) throw Error("options files are nested too deeply");
+    constexpr std::array<std::pair<std::string_view, bool>, 4> options{
+        {{"-o", true}, {"--output-file", true}, {"-optf", false}, {"--options-file", false}}};
+    std::optional<std::string> output;
+    for (std::size_t i = 0; i < args.size(); i++) {
+        for (const auto &[name, isOutput] : options) {
+            const std::string_view arg = args[i];
+            if (!arg.starts_with(name) || (arg.size() != name.size() && arg[name.size()] != '=')) continue;
+            if (arg.size() == name.size() && i + 1 == args.size()) throw Error(args[i] + " is missing its value");
+            const std::string value = arg.size() == name.size() ? args[++i] : args[i].substr(name.size() + 1);
+            if (isOutput) {
+                output = value;
+                break;
+            }
+            for (const auto part : std::views::split(value, ',')) {
+                const std::string path(part.begin(), part.end());
+                if (path.empty()) continue;
+                // nvlink reads the options file again, so it can't be a pipe.
+                struct stat info{};
+                if (stat(path.c_str(), &info) != 0 || !S_ISREG(info.st_mode))
+                    throw Error("options file " + path + " is missing or not a regular file");
+                std::ifstream file(path);
+                if (!file) throw Error("cannot read options file " + path);
+                const std::string contents(std::istreambuf_iterator<char>(file), {});
+                if (auto nested = findOutput(tokenize(contents), depth + 1)) output = std::move(nested);
+            }
+            break;
+        }
+    }
+    return output;
+}
+
+// Returns the n bytes at offset off of the output, or throws if they're outside it.
+template <typename Output> std::vector<char> readBytes(Output &output, std::uint64_t off, std::uint64_t n) {
+    if (off > output.size() || n > output.size() - off) throw Error("the output is a malformed ELF file");
+    return output.read(off, n);
+}
+
+template <typename T, typename Output> T readValue(Output &output, std::uint64_t off) {
+    T value{};
+    std::ranges::copy(readBytes(output, off, sizeof(T)), reinterpret_cast<char *>(&value));
+    return value;
+}
+
+// Blanks the hashes in the .note.nv.tkinfo sections of the output, reading only the headers it needs and those
+// sections, and writing back only the sections which change; the output's size and layout are unchanged. Output
+// provides size(), read(offset, count) returning a std::vector<char>, and write(offset, bytes). Returns whether the
+// output changed.
+template <typename Output> bool scrub(Output &output) {
+    const std::uint64_t size = output.size();
+    if (size < SELFMAG || std::string_view(readBytes(output, 0, SELFMAG).data(), SELFMAG) != ELFMAG) {
+        // E.g. a host linker script, from -ghls.
+        if (auto contents = readBytes(output, 0, size); blankHashes(contents))
+            throw Error("the output isn't an ELF file, but refers to the Nix store");
+        return false;
+    }
+    const auto ehdr = readValue<Elf64_Ehdr>(output, 0);
+    if (ehdr.e_ident[EI_CLASS] != ELFCLASS64 || ehdr.e_ident[EI_DATA] != ELFDATA2LSB ||
+        ehdr.e_shentsize != sizeof(Elf64_Shdr))
+        throw Error("the output isn't a 64-bit little-endian ELF file");
+    // With many sections, the number of sections and the index of the section names are in the first section header.
+    const auto first = readValue<Elf64_Shdr>(output, ehdr.e_shoff);
+    const std::uint64_t count = ehdr.e_shnum != 0 ? ehdr.e_shnum : first.sh_size;
+    const std::uint64_t namesIndex = ehdr.e_shstrndx != SHN_XINDEX ? ehdr.e_shstrndx : first.sh_link;
+    // Reading the first section header checked that e_shoff is within the output.
+    if (ehdr.e_shoff == 0 || count > (size - ehdr.e_shoff) / sizeof(Elf64_Shdr) || namesIndex >= count)
+        throw Error("the output is a malformed ELF file");
+    const auto section = [&](std::uint64_t i) {
+        return readValue<Elf64_Shdr>(output, ehdr.e_shoff + i * sizeof(Elf64_Shdr));
+    };
+    const auto namesHeader = section(namesIndex);
+    const auto namesBytes = readBytes(output, namesHeader.sh_offset, namesHeader.sh_size);
+    const std::string_view names(namesBytes.data(), namesBytes.size());
+
+    bool changed = false;
+    for (std::uint64_t i = 0; i < count; i++) {
+        const auto shdr = section(i);
+        if (shdr.sh_name >= names.size()) throw Error("the output is a malformed ELF file");
+        if (shdr.sh_type == SHT_NOBITS || !names.substr(shdr.sh_name).starts_with(".note.nv.tkinfo\0"sv)) continue;
+        auto contents = readBytes(output, shdr.sh_offset, shdr.sh_size);
+        if (blankHashes(contents)) {
+            output.write(shdr.sh_offset, contents);
+            changed = true;
+        }
+    }
+    return changed;
+}
+
+#ifdef NVLINK_WRAPPER_NO_MAIN
+
+// An output in memory, e.g. for a fuzzer.
+struct Buffer {
+    std::span<char> bytes;
+    std::uint64_t size() const { return bytes.size(); }
+    std::vector<char> read(std::uint64_t off, std::uint64_t n) const {
+        const auto part = bytes.subspan(off, n);
+        return {part.begin(), part.end()};
+    }
+    void write(std::uint64_t off, std::span<const char> data) { std::ranges::copy(data, bytes.begin() + off); }
+};
+
+bool scrub(std::span<char> bytes) {
+    Buffer buffer{bytes};
+    return scrub(buffer);
+}
+
+#else
+
+// The output file, read and written in place.
+class File {
+  public:
+    explicit File(const std::string &path) : path_(path), fd_(open(path.c_str(), O_RDWR | O_CLOEXEC)) {
+        struct stat info{};
+        if (fd_ < 0 || fstat(fd_, &info) != 0) fail("cannot open");
+        size_ = static_cast<std::uint64_t>(info.st_size);
+    }
+    File(const File &) = delete;
+    File &operator=(const File &) = delete;
+    ~File() {
+        if (fd_ >= 0) static_cast<void>(::close(fd_));
+    }
+
+    std::uint64_t size() const { return size_; }
+
+    std::vector<char> read(std::uint64_t off, std::uint64_t n) const {
+        std::vector<char> bytes(n);
+        for (std::uint64_t done = 0; done < n;) {
+            const ssize_t got = pread(fd_, bytes.data() + done, n - done, static_cast<off_t>(off + done));
+            if (got < 0 && errno == EINTR) continue;
+            if (got <= 0) fail("cannot read");
+            done += static_cast<std::uint64_t>(got);
+        }
+        return bytes;
+    }
+
+    void write(std::uint64_t off, std::span<const char> bytes) {
+        for (std::uint64_t done = 0; done < bytes.size();) {
+            const ssize_t put = pwrite(fd_, bytes.data() + done, bytes.size() - done, static_cast<off_t>(off + done));
+            if (put < 0 && errno == EINTR) continue;
+            if (put <= 0) fail("cannot write");
+            done += static_cast<std::uint64_t>(put);
+        }
+    }
+
+    void close() {
+        const int fd = std::exchange(fd_, -1);
+        if (::close(fd) != 0 && errno != EINTR) fail("cannot write");
+    }
+
+  private:
+    [[noreturn]] void fail(std::string_view what) const {
+        throw Error(std::string(what) + " " + path_ + ": " + std::strerror(errno));
+    }
+
+    std::string path_;
+    int fd_;
+    std::uint64_t size_ = 0;
+};
+
+#endif
+
+} // namespace
+
+#ifndef NVLINK_WRAPPER_NO_MAIN
+
+int main(int argc, char **argv) {
+    std::optional<std::string> output;
+    bool written = false;
+    try {
+        const std::string nvlink = wrapped(".nvlink-wrapped");
+        const auto args = std::span(argv, static_cast<std::size_t>(argc)).subspan(1);
+        output = findOutput(std::vector<std::string>(args.begin(), args.end()));
+
+        // The output is read back after nvlink writes it, so it can't be a pipe or a device.
+        struct stat before{};
+        const bool existed = output && stat(output->c_str(), &before) == 0;
+        if (existed && !S_ISREG(before.st_mode)) throw Error(*output + " is not a regular file");
+
+        // nvlink records the basename of argv[0] as the tool name.
+        const int status = run("nvlink", nvlink, argv);
+        if (WIFSIGNALED(status)) {
+            // Terminate with the same signal.
+            static_cast<void>(std::signal(WTERMSIG(status), SIG_DFL));
+            static_cast<void>(std::raise(WTERMSIG(status)));
+            return 128 + WTERMSIG(status);
+        }
+        if (WEXITSTATUS(status) != 0) return WEXITSTATUS(status);
+        if (!output) return 0; // e.g. --version
+
+        // Touch only what nvlink wrote: if the wrapper and nvlink disagree on the output, fail rather than leak.
+        struct stat after{};
+        const auto same = [](const timespec &a, const timespec &b) {
+            return a.tv_sec == b.tv_sec && a.tv_nsec == b.tv_nsec;
+        };
+        if (stat(output->c_str(), &after) != 0 || !S_ISREG(after.st_mode) ||
+            (existed && after.st_ino == before.st_ino && same(after.st_mtim, before.st_mtim) &&
+             same(after.st_ctim, before.st_ctim)))
+            throw Error("nvlink didn't write " + *output);
+
+        written = true;
+        File file(*output);
+        scrub(file);
+        file.close();
+        return 0;
+    } catch (const std::exception &e) {
+        std::cerr << "nvlink wrapper: error: " << e.what() << '\n';
+        // Don't leave behind an output which looks complete.
+        if (written) static_cast<void>(std::remove(output->c_str()));
+        return 1;
+    }
+}
+
+#endif
diff --git a/pkgs/development/cuda-modules/packages/cuda_nvcc/wrappers/wrapper.hpp b/pkgs/development/cuda-modules/packages/cuda_nvcc/wrappers/wrapper.hpp
new file mode 100644
index 000000000000..bca32bfcc1ae
--- /dev/null
+++ b/pkgs/development/cuda-modules/packages/cuda_nvcc/wrappers/wrapper.hpp
@@ -0,0 +1,120 @@
+// What the nvcc and nvlink wrappers share: how they read options files, find the tool they wrap, and run it; see
+// README.md.
+
+#pragma once
+
+#include <cerrno>
+#include <csignal>
+#include <cstring>
+#include <fcntl.h>
+#include <filesystem>
+#include <iostream>
+#include <optional>
+#include <stdexcept>
+#include <string>
+#include <string_view>
+#include <sys/prctl.h>
+#include <sys/types.h>
+#include <sys/wait.h>
+#include <system_error>
+#include <unistd.h>
+#include <utility>
+#include <vector>
+
+namespace wrapper {
+
+using namespace std::literals;
+
+struct Error : std::runtime_error {
+    using std::runtime_error::runtime_error;
+};
+
+// Splits an options file into arguments the way nvcc and nvlink do: arguments are separated by whitespace, double
+// quotes group, and a backslash escapes the next character. They drop escaped double quotes as well.
+inline std::vector<std::string> tokenize(std::string_view contents) {
+    std::vector<std::string> args;
+    std::optional<std::string> arg;
+    bool quoted = false;
+    bool escaped = false;
+    for (const char c : contents) {
+        if (!escaped && c == '\\') {
+            escaped = true;
+        } else if (!escaped && c == '"') {
+            quoted = !quoted;
+            if (!arg) arg.emplace();
+        } else if (!escaped && !quoted && " \t\n\r\f\v"sv.contains(c)) {
+            if (arg) args.push_back(*std::exchange(arg, std::nullopt));
+        } else {
+            if (!arg) arg.emplace();
+            if (c != '"') *arg += c;
+            escaped = false;
+        }
+    }
+    if (escaped || quoted) throw Error("an options file ends in a backslash or a quotation");
+    if (arg) args.push_back(*arg);
+    return args;
+}
+
+// Returns the real tool, named name, next to the wrapper wherever the wrapper is installed, copied, or linked from.
+inline std::string wrapped(std::string_view name) {
+    std::error_code error;
+    const auto self = std::filesystem::read_symlink("/proc/self/exe", error);
+    if (error) throw Error("cannot find the wrapper: " + error.message());
+    return self.parent_path() / name;
+}
+
+// Whether the wrapper is in the foreground process group of its controlling terminal.
+inline bool inForeground() {
+    const int tty = open("/dev/tty", O_RDONLY | O_NOCTTY | O_CLOEXEC);
+    if (tty < 0) return false;
+    const bool foreground = tcgetpgrp(tty) == getpgrp();
+    static_cast<void>(::close(tty));
+    return foreground;
+}
+
+// Runs the real tool, which errors call name, with argv and returns its wait status.
+inline int run(std::string_view name, const std::string &tool, char **argv) {
+    // An ignored SIGCHLD, which is inherited, would let the kernel reap the tool without telling the wrapper.
+    static_cast<void>(std::signal(SIGCHLD, SIG_DFL));
+    // Receive the signals to forward, and SIGCHLD, synchronously rather than in a handler.
+    sigset_t signals;
+    sigset_t original;
+    sigemptyset(&signals);
+    for (const int sig : {SIGHUP, SIGINT, SIGQUIT, SIGTERM, SIGUSR1, SIGUSR2, SIGCHLD}) sigaddset(&signals, sig);
+    sigprocmask(SIG_BLOCK, &signals, &original);
+
+    // In the foreground of a terminal, the tool stays in the wrapper's process group, so that it receives the signals
+    // from the terminal itself and the wrapper doesn't forward them. Otherwise the tool gets a process group of its
+    // own, so that a signal sent to the wrapper's process group (e.g. by timeout) reaches the tool once, by being
+    // forwarded.
+    const bool foreground = inForeground();
+    const pid_t parent = getpid();
+    const pid_t child = fork();
+    if (child < 0) throw Error("fork: "s + std::strerror(errno));
+    if (child == 0) {
+        // Don't outlive the wrapper.
+        if (prctl(PR_SET_PDEATHSIG, SIGKILL) != 0 || getppid() != parent) _exit(127);
+        if (!foreground && setpgid(0, 0) != 0) _exit(127);
+        sigprocmask(SIG_SETMASK, &original, nullptr);
+        // Keep argv[0], which the tool reports as its name.
+        execv(tool.c_str(), argv);
+        std::cerr << name << " wrapper: error: execv " << tool << ": " << std::strerror(errno) << '\n';
+        _exit(127);
+    }
+
+    for (;;) {
+        siginfo_t info;
+        if (sigwaitinfo(&signals, &info) < 0) continue; // EINTR
+        if (info.si_signo != SIGCHLD) {
+            if (!foreground || info.si_code != SI_KERNEL) kill(child, info.si_signo);
+            continue;
+        }
+        int status = 0;
+        if (waitpid(child, &status, WNOHANG) == child) {
+            sigprocmask(SIG_SETMASK, &original, nullptr);
+            return status;
+        }
+    }
+}
+
+} // namespace wrapper
