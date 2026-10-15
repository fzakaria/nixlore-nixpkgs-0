From: "Connor Baker" <ConnorBaker01@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] cudaPackages.cuda_nvcc: wrap nvlink to remove references to the Nix store from its output
Date: Thu, 15 Oct 2026 19:15:13 +0000
Message-ID: <574566.patch.7286ee480fd5@nixpkgs.nixlore.dev>
In-Reply-To: <574566@nixpkgs.nixlore.dev>
References: <574566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574566/commits/7286ee480fd5b13d5fc94c1e19b9ed4c1ad8a475
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nvlink records its command line, including the library directories (-L)
and the NVVM directory (-nvvmpath), in the .note.nv.tkinfo section of
the cubins it writes, which nvcc embeds in the binary or object it
links. Everything linked with nvcc therefore referred to cuda_nvcc and
the build's library directories. Neither nvlink nor nvcc can omit them.

The wrapper runs nvlink, then overwrites with e's, as
remove-references-to does, each hash of a store path in the
.note.nv.tkinfo sections of its output, rewriting only those sections
and leaving the output's size and layout unchanged. The only part of
nvlink's interface it depends on is how the output is named (-o, and
options files). It fails, removing the output, when it can't handle the
output. It finds nvlink next to itself, so it's built once with stdenv
for every CUDA release. See README.md.

Assisted-by: Claude Code (Claude Opus 5.5)
---
 .../cuda-modules/packages/cuda_nvcc/README.md | 109 +++++
 .../packages/cuda_nvcc/gpu-check.cu           |  28 ++
 .../packages/cuda_nvcc/gpu-check.nix          |  65 +++
 .../packages/cuda_nvcc/nvlink-wrapper.cpp     | 357 ++++++++++++++
 .../packages/cuda_nvcc/nvlink-wrapper.nix     |  38 ++
 .../packages/cuda_nvcc/package.nix            |  16 +
 .../cuda-modules/packages/cuda_nvcc/tests.nix | 439 ++++++++++++++++++
 .../packages/cuda_nvcc/tests/answer.cu        |   3 +
 .../packages/cuda_nvcc/tests/caller.cu        |   7 +
 .../packages/cuda_nvcc/tests/fake-nvlink      |  30 ++
 .../packages/cuda_nvcc/tests/kernel.cu        |   5 +
 .../packages/cuda_nvcc/tests/signal.py        |  44 ++
 12 files changed, 1141 insertions(+)
 create mode 100644 pkgs/development/cuda-modules/packages/cuda_nvcc/README.md
 create mode 100644 pkgs/development/cuda-modules/packages/cuda_nvcc/gpu-check.cu
 create mode 100644 pkgs/development/cuda-modules/packages/cuda_nvcc/gpu-check.nix
 create mode 100644 pkgs/development/cuda-modules/packages/cuda_nvcc/nvlink-wrapper.cpp
 create mode 100644 pkgs/development/cuda-modules/packages/cuda_nvcc/nvlink-wrapper.nix
 create mode 100644 pkgs/development/cuda-modules/packages/cuda_nvcc/tests.nix
 create mode 100644 pkgs/development/cuda-modules/packages/cuda_nvcc/tests/answer.cu
 create mode 100644 pkgs/development/cuda-modules/packages/cuda_nvcc/tests/caller.cu
 create mode 100755 pkgs/development/cuda-modules/packages/cuda_nvcc/tests/fake-nvlink
 create mode 100644 pkgs/development/cuda-modules/packages/cuda_nvcc/tests/kernel.cu
 create mode 100644 pkgs/development/cuda-modules/packages/cuda_nvcc/tests/signal.py

diff --git a/pkgs/development/cuda-modules/packages/cuda_nvcc/README.md b/pkgs/development/cuda-modules/packages/cuda_nvcc/README.md
new file mode 100644
index 000000000000..a7ee243bab24
--- /dev/null
+++ b/pkgs/development/cuda-modules/packages/cuda_nvcc/README.md
@@ -0,0 +1,109 @@
+# cuda_nvcc
+
+## nvlink wrapper
+
+`bin/nvlink` is a wrapper around NVIDIA's nvlink, which is installed as `bin/.nvlink-wrapped`. The wrapper is built
+from [`nvlink-wrapper.cpp`](./nvlink-wrapper.cpp) by [`nvlink-wrapper.nix`](./nvlink-wrapper.nix)
+(`passthru.nvlinkWrapper`) with the ordinary stdenv, once for every CUDA release, and copied into `cuda_nvcc`.
+
+### Why
+
+nvlink records its command line in a note (`.note.nv.tkinfo`) in each cubin it writes, which nvcc embeds in the
+`.nv_fatbin` section of the binary or object it links. The command line includes the library search paths (`-L`),
+both those from `nvcc.profile` and those passed by the build, and with link-time optimization the NVVM directory
+(`-nvvmpath`). Without the wrapper, these paths in the Nix store make `cuda_nvcc` and the build's dependencies runtime
+dependencies of everything linked with nvcc, whether through a whole-program link, a link of relocatable device code,
+or a device-link object (`nvcc -dlink`) in a static library, and whether the result is linked statically or
+dynamically. (Nix doesn't find references in fatbins compressed with `-Xfatbin -compress-all`, but the paths are still
+there.)
+
+`cuobjdump -elf` shows the note (abridged):
+
+```
+.section .note.nv.tkinfo
+    Tool Name: nvlink
+    Tool Version: Cuda compilation tools, release 13.4, V13.4.92
+    Tool Command Line Arguments: -arch sm_121a -m 64 -l cudadevrt -L /nix/store/...-cuda_cudart-13.4.92/lib,/nix/store/...-cuda_nvcc-13.4.92/bin/..//lib/stubs,... -cpu-arch AARCH64
+```
+
+nvlink writes the note from CUDA 12.8 for some architectures (e.g. `sm_100`, `sm_120`, and `sm_121a`, but not `sm_89`
+or `sm_90`), and from CUDA 13 for all of them. CUDA 13's nvlink also keeps the notes of the cubins (`*.cubin`) it
+links; CUDA 12's drops them. Neither nvlink nor nvcc has an option to omit the note or the arguments it records.
+
+The alternatives don't work:
+
+- Setting `LIBRARY_PATH` in `nvcc.profile` keeps nvcc's own directories out of the note, as nvlink searches it without
+  recording it, but not the `-L` passed by builds; and link-time optimization requires `-nvvmpath`.
+- Removing references after the build (e.g. with `remove-references-to`) has to be done by every package, and removes
+  legitimate references to the same store paths.
+- `patchelf` and `objcopy` work with whole sections; the note is inside `.nv_fatbin`, a container which
+  only nvcc's tools write.
+- `makeBinaryWrapper` can neither rewrite arguments nor run anything after the program it wraps.
+
+### How
+
+The wrapper runs `.nvlink-wrapped` from its own directory (found through `/proc/self/exe`, so also when the wrapper
+is run through a symbolic link, e.g. from `cudatoolkit`) with the same arguments (including `argv[0]`, whose basename
+nvlink records as the tool name) and environment. If nvlink succeeds, the wrapper overwrites with `e`s, as
+`remove-references-to` does, each hash of a path in the Nix store (32 characters of Nix's base-32 alphabet, which lacks
+`e`) in the `.note.nv.tkinfo` sections of its output. Nix finds references by these hashes, whatever the spelling of
+the path. The wrapper reads only the ELF headers it needs and those sections, and writes back only the sections which
+change, so the output's size and layout are unchanged: only the recorded command lines change, e.g. to
+`-L /nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-cuda_nvcc-13.4.92/...`.
+
+The only arguments the wrapper interprets are those naming the output (the last `-o` or `--output-file`), including
+those in options files (`-optf`), which nvcc uses for long command lines. It depends on nothing else of nvlink: not on
+the format of the note, nor on which arguments nvlink records.
+
+The wrapper forwards `SIGHUP`, `SIGINT`, `SIGQUIT`, `SIGTERM`, `SIGUSR1`, and `SIGUSR2` to nvlink, so that nvlink
+receives each signal sent to the wrapper once:
+
+- In the foreground of a terminal, nvlink stays in the wrapper's process group, so signals from the terminal (e.g.
+  Ctrl-C) reach it directly, and the wrapper doesn't forward them.
+- Otherwise, as in a build, nvlink runs in a process group of its own, so a signal sent to the wrapper's process group
+  (e.g. by `timeout`) reaches nvlink only by being forwarded.
+
+nvlink is killed if the wrapper dies. If nvlink fails, the wrapper exits with its status, or is killed by the same
+signal, and leaves the output as nvlink left it.
+
+Rather than let a reference through, the wrapper fails with an error starting with `nvlink wrapper: error:`, removing
+the output if nvlink wrote it, when:
+
+- it can't parse the arguments naming the output (e.g. an options file which isn't a regular file, which nvlink would
+  then find empty, as the wrapper reads options files first), before nvlink runs;
+- the output exists and isn't a regular file (e.g. `/dev/stdout` when it's a pipe), which the wrapper couldn't read
+  back, before nvlink runs;
+- nvlink didn't write the output the wrapper found, e.g. because they disagree on the arguments;
+- the output is an ELF file which isn't 64-bit and little-endian (as every CUDA ELF file is), or is malformed; or
+- the output isn't an ELF file (e.g. a host linker script, from `-ghls`), but refers to the Nix store.
+
+The wrapper is found wherever nvcc runs (nvcc looks for nvlink next to itself), as well as by anything running nvlink
+directly, e.g. Clang, whose `clang-nvlink-wrapper` runs nvlink from the CUDA installation for relocatable device code
+(`-fgpu-rdc`) and passes Clang's own library directory, which nvlink records too. It doesn't remove references to the
+Nix store from anything else, e.g. the line information of device code compiled with `-lineinfo` or `-G`.
+
+The libraries which produce device code record only options in the note, never search paths or other paths in the Nix
+store (checked with CUDA 13.4): nvJitLink, nvPTXCompiler, NVRTC, and ptxas (which records at most the basenames of
+files). nvJitLink, like CUDA 13's nvlink, keeps the notes of the cubins it links, so a cubin written by an unwrapped
+nvlink passes its paths on. No package in Nixpkgs uses these libraries to produce device code while building.
+
+### Testing
+
+- `cudaPackages.cuda_nvcc.tests` links with nvcc and nvlink in the ways listed above, and with Clang (CUDA 12.8 and
+  12.9, as Clang 21 can't parse CUDA 13's headers, and not on x86_64, where the Clang wrapper passes the device code a
+  flag Clang rejects), and checks the notes in the results with `cuobjdump`; the results must not refer to `cuda_nvcc`
+  or `cuda_cudart` (or Clang). `cuobjdump` also reads the notes of compressed fatbins (`-Xfatbin -compress-all`), in
+  which Nix doesn't find references, so `nvcc-compressed` checks those. The `wrapper` test puts the installed wrapper
+  next to a stand-in for nvlink ([`tests/fake-nvlink`](./tests/fake-nvlink)) to check how it runs nvlink and handles
+  its output. With CUDA 12.6, nvlink writes no note, so only the `wrapper` test checks the wrapper.
+- `cudaPackages.cuda_nvcc.gpuCheck` (requires a GPU) runs programs linked through the wrapper.
+
+When the wrapper fails, run the command with `bin/.nvlink-wrapped` in place of `bin/nvlink` and inspect its output with
+`cuobjdump -elf`.
+
+### Development
+
+The wrapper is C++23 and builds with stdenv's compiler. Defining `NVLINK_WRAPPER_NO_MAIN` omits `main` and the code
+which runs nvlink, so `tokenize`, `findOutput`, and `scrub` (on a `std::span<char>` holding an output) can be exercised
+directly, e.g. by a fuzzer including the source file. Before changing it, check it with `clang-tidy`, `cppcheck`,
+`g++ -fanalyzer`, and a build with `-fsanitize=address,undefined` running the tests above.
diff --git a/pkgs/development/cuda-modules/packages/cuda_nvcc/gpu-check.cu b/pkgs/development/cuda-modules/packages/cuda_nvcc/gpu-check.cu
new file mode 100644
index 000000000000..18f1630464bb
--- /dev/null
+++ b/pkgs/development/cuda-modules/packages/cuda_nvcc/gpu-check.cu
@@ -0,0 +1,28 @@
+// Launches a kernel from another kernel, which nvlink links with libcudadevrt, and prints the result.
+
+#include <cstdio>
+
+#define CHECK(call)                                                                                                    \
+    do {                                                                                                               \
+        cudaError_t error = (call);                                                                                    \
+        if (error != cudaSuccess) {                                                                                    \
+            std::fprintf(stderr, "%s: %s\n", #call, cudaGetErrorString(error));                                       \
+            return 1;                                                                                                  \
+        }                                                                                                              \
+    } while (0)
+
+__global__ void child(int *p) { *p = 42; }
+
+__global__ void parent(int *p) { child<<<1, 1>>>(p); }
+
+int main() {
+    int *device = nullptr;
+    int host = 0;
+    CHECK(cudaMalloc(&device, sizeof(int)));
+    parent<<<1, 1>>>(device);
+    CHECK(cudaGetLastError());
+    CHECK(cudaDeviceSynchronize());
+    CHECK(cudaMemcpy(&host, device, sizeof(int), cudaMemcpyDeviceToHost));
+    std::printf("%d\n", host);
+    return 0;
+}
diff --git a/pkgs/development/cuda-modules/packages/cuda_nvcc/gpu-check.nix b/pkgs/development/cuda-modules/packages/cuda_nvcc/gpu-check.nix
new file mode 100644
index 000000000000..8dc49ba19616
--- /dev/null
+++ b/pkgs/development/cuda-modules/packages/cuda_nvcc/gpu-check.nix
@@ -0,0 +1,65 @@
+{
+  addDriverRunpath,
+  backendStdenv,
+  cuda_cudart,
+  cuda_nvcc,
+  flags,
+  lib,
+}:
+# Checks that programs linked through the nvlink wrapper run; see README.md.
+backendStdenv.mkDerivation {
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  name = "${cuda_nvcc.name}-gpu-check";
+
+  # NOTE: -dlto conflicts with -gencode, so the link-time optimized program is built for the first architecture only.
+  variants = [
+    flags.gencodeString
+    "-arch=${lib.head flags.realArches} -dlto"
+  ];
+
+  nativeBuildInputs = [ cuda_nvcc ];
+
+  buildInputs = [ cuda_cudart ];
+
+  dontUnpack = true;
+  dontConfigure = true;
+
+  buildPhase = ''
+    runHook preBuild
+    for i in "''${!variants[@]}"; do
+      # shellcheck disable=SC2086
+      nvcc -rdc=true ''${variants[$i]} ${./gpu-check.cu} -L${lib.getOutput "static" cuda_cudart}/lib -o "program-$i"
+    done
+    runHook postBuild
+  '';
+
+  doCheck = true;
+  checkPhase = ''
+    runHook preCheck
+    export LD_LIBRARY_PATH="$(readlink -mnv "${addDriverRunpath.driverLink}/lib")"
+    for i in "''${!variants[@]}"; do
+      nixLog "running the program built with ''${variants[$i]}"
+      status=0
+      output="$("./program-$i")" || status=$?
+      if ((status != 0)) || [[ $output != 42 ]]; then
+        nixErrorLog "expected the program to print 42, but it printed \"$output\" and exited with $status"
+        exit 1
+      fi
+    done
+    runHook postCheck
+  '';
+
+  installPhase = ''
+    runHook preInstall
+    touch "$out"
+    runHook postInstall
+  '';
+
+  requiredSystemFeatures = [ "cuda" ];
+
+  meta = {
+    inherit (cuda_nvcc.meta) badPlatforms platforms teams;
+  };
+}
diff --git a/pkgs/development/cuda-modules/packages/cuda_nvcc/nvlink-wrapper.cpp b/pkgs/development/cuda-modules/packages/cuda_nvcc/nvlink-wrapper.cpp
new file mode 100644
index 000000000000..ade8e56a5862
--- /dev/null
+++ b/pkgs/development/cuda-modules/packages/cuda_nvcc/nvlink-wrapper.cpp
@@ -0,0 +1,357 @@
+// Wrapper for nvlink which removes references to the Nix store from the command line nvlink records in its output; see
+// README.md. The real nvlink is .nvlink-wrapped, next to the wrapper.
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
+#include <filesystem>
+#include <fstream>
+#include <iostream>
+#include <iterator>
+#include <optional>
+#include <ranges>
+#include <span>
+#include <stdexcept>
+#include <string>
+#include <string_view>
+#include <sys/prctl.h>
+#include <sys/stat.h>
+#include <sys/types.h>
+#include <sys/wait.h>
+#include <unistd.h>
+#include <utility>
+#include <vector>
+
+namespace {
+
+using namespace std::literals;
+
+struct Error : std::runtime_error {
+    using std::runtime_error::runtime_error;
+};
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
+// Splits an options file into arguments the way nvlink does: arguments are separated by whitespace, double quotes
+// group, and a backslash escapes the next character. nvlink drops escaped double quotes as well.
+std::vector<std::string> tokenize(std::string_view contents) {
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
+// Returns the real nvlink, next to the wrapper wherever the wrapper is installed, copied, or linked from.
+std::string wrapped() {
+    std::error_code error;
+    const auto self = std::filesystem::read_symlink("/proc/self/exe", error);
+    if (error) throw Error("cannot find the wrapper: " + error.message());
+    return self.parent_path() / ".nvlink-wrapped";
+}
+
+// Whether the wrapper is in the foreground process group of its controlling terminal.
+bool inForeground() {
+    const int tty = open("/dev/tty", O_RDONLY | O_NOCTTY | O_CLOEXEC);
+    if (tty < 0) return false;
+    const bool foreground = tcgetpgrp(tty) == getpgrp();
+    static_cast<void>(::close(tty));
+    return foreground;
+}
+
+// Runs the real nvlink with argv and returns its wait status.
+int run(const std::string &nvlink, char **argv) {
+    // An ignored SIGCHLD, which is inherited, would let the kernel reap nvlink without telling the wrapper.
+    static_cast<void>(std::signal(SIGCHLD, SIG_DFL));
+    // Receive the signals to forward, and SIGCHLD, synchronously rather than in a handler.
+    sigset_t signals;
+    sigset_t original;
+    sigemptyset(&signals);
+    for (const int sig : {SIGHUP, SIGINT, SIGQUIT, SIGTERM, SIGUSR1, SIGUSR2, SIGCHLD}) sigaddset(&signals, sig);
+    sigprocmask(SIG_BLOCK, &signals, &original);
+
+    // In the foreground of a terminal, nvlink stays in the wrapper's process group, so that it receives the signals
+    // from the terminal itself and the wrapper doesn't forward them. Otherwise nvlink gets a process group of its own,
+    // so that a signal sent to the wrapper's process group (e.g. by timeout) reaches nvlink once, by being forwarded.
+    const bool foreground = inForeground();
+    const pid_t parent = getpid();
+    const pid_t child = fork();
+    if (child < 0) throw Error("fork: "s + std::strerror(errno));
+    if (child == 0) {
+        // Don't outlive the wrapper.
+        if (prctl(PR_SET_PDEATHSIG, SIGKILL) != 0 || getppid() != parent) _exit(127);
+        if (!foreground && setpgid(0, 0) != 0) _exit(127);
+        sigprocmask(SIG_SETMASK, &original, nullptr);
+        // Keep argv[0], whose basename nvlink records as the tool name.
+        execv(nvlink.c_str(), argv);
+        std::cerr << "nvlink wrapper: error: execv " << nvlink << ": " << std::strerror(errno) << '\n';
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
+        const std::string nvlink = wrapped();
+        const auto args = std::span(argv, static_cast<std::size_t>(argc)).subspan(1);
+        output = findOutput(std::vector<std::string>(args.begin(), args.end()));
+
+        // The output is read back after nvlink writes it, so it can't be a pipe or a device.
+        struct stat before{};
+        const bool existed = output && stat(output->c_str(), &before) == 0;
+        if (existed && !S_ISREG(before.st_mode)) throw Error(*output + " is not a regular file");
+
+        const int status = run(nvlink, argv);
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
diff --git a/pkgs/development/cuda-modules/packages/cuda_nvcc/nvlink-wrapper.nix b/pkgs/development/cuda-modules/packages/cuda_nvcc/nvlink-wrapper.nix
new file mode 100644
index 000000000000..048eb9e25764
--- /dev/null
+++ b/pkgs/development/cuda-modules/packages/cuda_nvcc/nvlink-wrapper.nix
@@ -0,0 +1,38 @@
+{
+  lib,
+  stdenv,
+}:
+# The nvlink wrapper, which cuda_nvcc installs as bin/nvlink; see README.md. It runs .nvlink-wrapped from its own
+# directory, so it doesn't depend on the CUDA release and is built once with the ordinary stdenv.
+stdenv.mkDerivation {
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  name = "nvlink-wrapper";
+
+  src = ./nvlink-wrapper.cpp;
+
+  dontUnpack = true;
+  dontConfigure = true;
+
+  # NOTE: libstdc++ is linked statically, as nvlink doesn't use it and may run with an incompatible one on
+  # LD_LIBRARY_PATH (e.g. from JAX).
+  buildPhase = ''
+    runHook preBuild
+    "$CXX" -std=c++23 -O2 -Wall -Wextra -static-libstdc++ -static-libgcc "$src" -o nvlink-wrapper
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+    install -D --mode=0755 nvlink-wrapper "$out/bin/nvlink-wrapper"
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Wrapper for nvlink which removes references to the Nix store from its output";
+    license = lib.licenses.mit;
+    platforms = lib.platforms.linux;
+    teams = [ lib.teams.cuda ];
+  };
+}
diff --git a/pkgs/development/cuda-modules/packages/cuda_nvcc/package.nix b/pkgs/development/cuda-modules/packages/cuda_nvcc/package.nix
index 8791f2b11717..55d288f82b7d 100644
--- a/pkgs/development/cuda-modules/packages/cuda_nvcc/package.nix
+++ b/pkgs/development/cuda-modules/packages/cuda_nvcc/package.nix
@@ -2,6 +2,8 @@
   _cuda,
   backendStdenv,
   buildRedist,
+  callPackage,
+  callPackages,
   setupCudaHook,
   cudaAtLeast,
   cudaOlder,
@@ -166,6 +168,14 @@ buildRedist (finalAttrs: {
           "''${!outputBin:?}/bin/nvcc" \
           --prefix PATH : ${lib.makeBinPath [ backendStdenv.cc ]}
       ''
+      # nvlink records its command line, including the library and NVVM directories in the Nix store, in the cubins it
+      # writes. See README.md.
+      # NOTE: The wrapper is copied rather than linked, so that cuda_nvcc doesn't refer to it.
+      + ''
+        nixLog "wrapping nvlink to remove references to the Nix store from the command line it records"
+        mv --verbose "''${!outputBin:?}/bin/nvlink" "''${!outputBin:?}/bin/.nvlink-wrapped"
+        install --mode=0755 "${finalAttrs.passthru.nvlinkWrapper}/bin/nvlink-wrapper" "''${!outputBin:?}/bin/nvlink"
+      ''
       # Fix compatibility with glibc 2.42:
       # The cospi|sinpi|rsqrt function signatures in include/common/math_functions.h do not match
       # glibc 2.42's.
@@ -253,6 +263,12 @@ buildRedist (finalAttrs: {
     }
   ];
 
+  passthru = {
+    nvlinkWrapper = callPackage ./nvlink-wrapper.nix { };
+    gpuCheck = callPackage ./gpu-check.nix { cuda_nvcc = finalAttrs.finalPackage; };
+    tests = callPackages ./tests.nix { cuda_nvcc = finalAttrs.finalPackage; };
+  };
+
   meta = {
     description = "CUDA compiler driver";
     homepage = "https://docs.nvidia.com/cuda/cuda-compiler-driver-nvcc";
diff --git a/pkgs/development/cuda-modules/packages/cuda_nvcc/tests.nix b/pkgs/development/cuda-modules/packages/cuda_nvcc/tests.nix
new file mode 100644
index 000000000000..3af567253c96
--- /dev/null
+++ b/pkgs/development/cuda-modules/packages/cuda_nvcc/tests.nix
@@ -0,0 +1,439 @@
+{
+  backendStdenv,
+  cccl,
+  cuda_crt,
+  cuda_cudart,
+  cuda_cuobjdump,
+  cuda_nvcc,
+  cudaAtLeast,
+  cudaOlder,
+  flags,
+  lib,
+  libcurand,
+  llvmPackages,
+  python3,
+  testers,
+}:
+# Tests for the nvlink wrapper; see README.md.
+let
+  # nvlink records its command line from CUDA 12.8 for some architectures, including sm_100, and from CUDA 13 for all.
+  # The tests link programs without running them, so they use one of those architectures.
+  recordsCommandLine = cudaAtLeast "12.8";
+  arch = if recordsCommandLine then "sm_100" else lib.head flags.realArches;
+
+  cudadevrtDir = "${lib.getOutput "static" cuda_cudart}/lib";
+
+  helpers = ''
+    # Prints the command line recorded in each note written by nvlink.
+    nvlinkOptions() {
+      cuobjdump -elf "$1" \
+        | awk '/Tool Name:/ { nvlink = ($3 == "nvlink") } nvlink && /Arguments:/ { sub(/.*Arguments: /, ""); print; nvlink = 0 }'
+    }
+
+    # Fails if a note in the file refers to the Nix store (by the hash of a store path, as Nix finds references), or if
+    # nvlink wrote no note where it should have.
+    checkNotes() {
+      if cuobjdump -elf "$1" | grep -E 'Tool [A-Za-z ]+: .*[0-9a-df-np-sv-z]{32}'; then
+        nixErrorLog "a note in $1 refers to the Nix store"
+        exit 1
+      fi
+      local options
+      options="$(nvlinkOptions "$1")"
+      if [[ -z $options ]] && ${lib.boolToString recordsCommandLine}; then
+        nixErrorLog "found no note from nvlink in $1"
+        exit 1
+      fi
+      nixLog "nvlink recorded in $1: $options"
+    }
+
+    # Runs a command which must fail with the wrapper's error, message, and remove the output, result.
+    expectFailure() {
+      local message="$1"
+      shift
+      if "$@" 2> stderr.txt; then
+        nixErrorLog "expected $* to fail"
+        exit 1
+      fi
+      cat stderr.txt
+      grep -F "nvlink wrapper: error: $message" stderr.txt
+      if [[ -e result ]]; then
+        nixErrorLog "expected the output to be removed"
+        exit 1
+      fi
+    }
+  '';
+
+  mkTest =
+    name: script:
+    backendStdenv.mkDerivation {
+      __structuredAttrs = true;
+      strictDeps = true;
+
+      name = "${cuda_nvcc.name}-${name}";
+
+      inherit arch;
+
+      nativeBuildInputs = [
+        cuda_cuobjdump
+        cuda_nvcc
+      ];
+
+      buildInputs = [ cuda_cudart ];
+
+      dontUnpack = true;
+      dontConfigure = true;
+
+      buildPhase = ''
+        runHook preBuild
+        cp ${./tests/kernel.cu} kernel.cu
+        cp ${./tests/caller.cu} caller.cu
+        cp ${./tests/answer.cu} answer.cu
+        cp ${./gpu-check.cu} gpu-check.cu
+      ''
+      + helpers
+      + script
+      + ''
+        runHook postBuild
+      '';
+
+      installPhase = ''
+        runHook preInstall
+        mkdir -p "$out"
+        [[ ! -e result ]] || cp -v result "$out/"
+        runHook postInstall
+      '';
+
+      # The directories nvlink records must not become runtime dependencies. (Nix doesn't find references in compressed
+      # fatbins, e.g. with -Xfatbin -compress-all, so checkNotes is what checks those.)
+      disallowedRequisites = [ cuda_nvcc ] ++ map (output: cuda_cudart.${output}) cuda_cudart.outputs;
+
+      meta = {
+        inherit (cuda_nvcc.meta) badPlatforms platforms teams;
+      };
+    };
+in
+{
+  # nvcc runs nvlink for a whole-program link, even without -rdc.
+  nvcc-whole-program = mkTest "nvcc-whole-program" ''
+    nvcc -arch="$arch" kernel.cu -o result
+    checkNotes result
+  '';
+
+  # The -L passed by the build is removed along with nvcc's own.
+  nvcc-library-dir = mkTest "nvcc-library-dir" ''
+    nvcc -arch="$arch" -rdc=true caller.cu answer.cu -L${cudadevrtDir} -o result
+    checkNotes result
+  '';
+
+  # Nix doesn't find references in a compressed fatbin, so disallowedRequisites can't catch them there; checkNotes reads
+  # the notes through cuobjdump, which decompresses them.
+  nvcc-compressed = mkTest "nvcc-compressed" ''
+    nvcc -arch="$arch" -rdc=true -Xfatbin -compress-all caller.cu answer.cu -L${cudadevrtDir} -o result
+    checkNotes result
+    options="$(nvlinkOptions result)"
+    if [[ -n $options ]] && grep -a -q -F -- "$options" result; then
+      nixErrorLog "expected the note in result to be compressed"
+      exit 1
+    fi
+  '';
+
+  # The host linker copies the fatbin, and so the note, as-is.
+  nvcc-static-executable =
+    (mkTest "nvcc-static-executable" ''
+      nvcc -arch="$arch" -rdc=true -Xcompiler -static caller.cu answer.cu -L${cudadevrtDir} -o result
+      if readelf --program-headers result | grep -E 'INTERP|DYNAMIC'; then
+        nixErrorLog "expected result to be a static executable"
+        exit 1
+      fi
+      # cuobjdump doesn't find the device code in a static executable.
+      objcopy --dump-section .nv_fatbin=fatbin result
+      checkNotes fatbin
+    '').overrideAttrs
+      (prevAttrs: {
+        buildInputs = prevAttrs.buildInputs ++ [ (lib.getOutput "static" backendStdenv.cc.libc) ];
+      });
+
+  # A device-link object in a static library, as from CMake's CUDA_RESOLVE_DEVICE_SYMBOLS.
+  nvcc-device-link-object = mkTest "nvcc-device-link-object" ''
+    nvcc -arch="$arch" -rdc=true -c caller.cu answer.cu
+    nvcc -arch="$arch" -dlink caller.o answer.o -L${cudadevrtDir} -o dlink.o
+    ar rcs result caller.o answer.o dlink.o
+    checkNotes result
+  '';
+
+  # nvcc passes long command lines to nvlink in an options file, which names the output (CUDA 12.8 and newer; CUDA 12.6
+  # passes them directly).
+  nvcc-options-file = mkTest "nvcc-options-file" ''
+    libdirs=()
+    for i in $(seq 1000); do
+      libdirs+=("-L$NIX_BUILD_TOP/a/directory/with/a/long/enough/name/to/make/the/command/line/long/$i")
+    done
+    nvcc -arch="$arch" -rdc=true caller.cu answer.cu -L${cudadevrtDir} "''${libdirs[@]}" -o result --dryrun 2> dryrun.txt
+    ${lib.optionalString recordsCommandLine "grep -F 'nvlink -optf' dryrun.txt"}
+    nvcc -arch="$arch" -rdc=true caller.cu answer.cu -L${cudadevrtDir} "''${libdirs[@]}" -o result
+    checkNotes result
+  '';
+
+  # The wrapper doesn't depend on setup hooks, as with nix develop or a build system outside stdenv.
+  nvcc-empty-environment = mkTest "nvcc-empty-environment" ''
+    env -i TMPDIR="$TMPDIR" ${lib.getExe cuda_nvcc} -arch="$arch" -rdc=true caller.cu answer.cu \
+      ${
+        lib.concatMapStringsSep " " (p: "-I${lib.getInclude p}/include") (
+          [ cuda_cudart ] ++ lib.optionals (cudaAtLeast "13.0") [ cuda_crt ]
+        )
+      } \
+      -L${cudadevrtDir} -o result
+    checkNotes result
+  '';
+
+  # nvlink called directly, with each spelling of the output and options files.
+  nvlink-output = mkTest "nvlink-output" ''
+    nvcc -arch="$arch" -rdc=true -c caller.cu answer.cu
+    link() {
+      nvlink --arch="$arch" caller.o answer.o -L ${cudadevrtDir} "''${@:2}"
+      checkNotes "$1"
+    }
+    link a -o a
+    link b -o=b
+    link c --output-file c
+    link d --output-file=d
+    link e -o ignored -o e
+
+    # Double quotes group, a backslash escapes (dropping escaped double quotes), and options files may include others.
+    printf '%s\n' '-o "f g"' > quoted.optf
+    printf '%s\n' '-o h\ i' > escaped.optf
+    printf '%s\n' '-o "j\"k"' > escaped-quote.optf
+    printf '%s\n' '-L ${cudadevrtDir}' '-optf quoted.optf' > nested.optf
+    link "f g" -optf quoted.optf
+    link "h i" -optf escaped.optf
+    link jk -optf escaped-quote.optf
+    link "f g" --options-file=nested.optf
+    link "h i" -optf nested.optf,,escaped.optf
+
+    # Only the hashes change, to e's (octal 145): the output is otherwise the same as nvlink's.
+    (exec -a nvlink ${cuda_nvcc}/bin/.nvlink-wrapped --arch="$arch" caller.o answer.o -L ${cudadevrtDir} -o unwrapped)
+    [[ $(stat -c %s a) == $(stat -c %s unwrapped) ]]
+    cmp -l a unwrapped > differences || true
+    awk '$2 != 145 { print "unexpected difference: " $0; exit 1 }' differences
+    ${lib.optionalString recordsCommandLine "[[ -s differences ]]"}
+
+    # A host linker script is written as-is.
+    nvlink -ghls lcs-abs -o wrapped.ld
+    ${cuda_nvcc}/bin/.nvlink-wrapped -ghls lcs-abs -o unwrapped.ld
+    cmp wrapped.ld unwrapped.ld
+
+    nvlink --version
+  '';
+
+  # CUDA 13's nvlink keeps the notes of the cubins it links, including those of cubins linked without the wrapper, which
+  # the wrapper scrubs too.
+  nvlink-input-notes = mkTest "nvlink-input-notes" ''
+    nvcc -arch="$arch" -rdc=true -c caller.cu answer.cu
+    # NOTE: nvlink only links inputs named *.cubin as cubins, and before CUDA 13, a relocatable link of relocatable
+    # device code requires libcudadevrt.
+    (exec -a nvlink ${cuda_nvcc}/bin/.nvlink-wrapped --arch="$arch" -r caller.o answer.o -L ${cudadevrtDir} -lcudadevrt \
+      -o input.cubin)
+    nvlink --arch="$arch" input.cubin -L ${cudadevrtDir} -o result
+    checkNotes result
+    if ${lib.boolToString (cudaAtLeast "13.0")} && (( $(nvlinkOptions result | wc -l) < 2 )); then
+      nixErrorLog "expected nvlink to keep the note of its input"
+      exit 1
+    fi
+  '';
+
+  # The wrapper reads the output back, so an output which isn't a regular file fails before nvlink runs.
+  nvlink-stream-output = mkTest "nvlink-stream-output" ''
+    nvcc -arch="$arch" -rdc=true -c caller.cu answer.cu
+    # The wrapper would block reading back the output from the pipe.
+    expectFailure "/dev/stdout is not a regular file" \
+      timeout -s KILL 60 bash -c "nvlink --arch=$arch caller.o answer.o -o /dev/stdout | cat > streamed; exit \''${PIPESTATUS[0]}"
+    [[ ! -s streamed ]]
+  '';
+
+  # nvlink's errors and exit status are passed through.
+  nvlink-error = testers.testBuildFailure' {
+    drv = mkTest "nvlink-error" ''
+      nvcc -arch="$arch" -rdc=true -c caller.cu
+      # Without answer.o.
+      nvlink --arch="$arch" caller.o -o result
+    '';
+    expectedBuilderExitCode = 255;
+    expectedBuilderLogEntries = [ "Undefined reference to '_Z6answerv'" ];
+  };
+
+  # The installed wrapper's handling of nvlink as a process and of its output, with a stand-in for nvlink next to it.
+  wrapper =
+    (mkTest "wrapper" ''
+      cp ${cuda_nvcc}/bin/nvlink nvlink
+      cp ${./tests/fake-nvlink} .nvlink-wrapped
+      chmod +w nvlink
+      chmod +x .nvlink-wrapped
+      patchShebangs .nvlink-wrapped
+      mkdir alone
+      cp nvlink alone/nvlink
+      export FAKE_LOG=$PWD/log
+
+      status() { "$@" && echo 0 || echo $?; }
+      signal() { python3 ${./tests/signal.py} "$@"; }
+      expect() {
+        if [[ $1 != "$2" ]]; then
+          nixErrorLog "$3: expected $2, got $1"
+          exit 1
+        fi
+      }
+
+      # Exit statuses, arguments, and the environment are passed through.
+      expect "$(FAKE=exit FAKE_STATUS=3 status ./nvlink)" 3 "nvlink's exit status"
+      FAKE=exit FAKE_STATUS=0 FAKE_ENV="a b" ./nvlink "x y" ""
+      # Outside the foreground of a terminal, as here, nvlink runs in a process group of its own.
+      expect "$(cat log)" $'x y\n\nFAKE_ENV=a b\npid='"$(sed -n 's/^pid=//p' log)"$'\ngroup=own' \
+        "nvlink's arguments, environment, and process group"
+      expect "$(status ./alone/nvlink)" 127 "the exit status without .nvlink-wrapped next to the wrapper"
+      # The wrapper finds nvlink next to itself rather than to the link it was run through.
+      mkdir linked
+      ln -s ../nvlink linked/nvlink
+      expect "$(FAKE=exit FAKE_STATUS=4 status ./linked/nvlink)" 4 "nvlink's exit status through a symbolic link"
+      # The wrapper forwards SIGTERM rather than exiting, so the timeout kills it.
+      ignoringSigchld='import os, signal, sys; signal.signal(signal.SIGCHLD, signal.SIG_IGN); os.execv(sys.argv[1], sys.argv[1:])'
+      expect "$(FAKE=exit FAKE_STATUS=3 status timeout -s KILL 60 python3 -c "$ignoringSigchld" ./nvlink)" 3 \
+        "nvlink's exit status with SIGCHLD ignored, which is inherited"
+
+      # If nvlink is killed by a signal, so is the wrapper.
+      expect "$(FAKE=kill FAKE_SIGNAL=TERM signal none - ./nvlink)" -15 "how the wrapper exits when nvlink is killed"
+
+      # Signals sent to the wrapper, or to its process group, are forwarded to nvlink once.
+      for sig in HUP INT QUIT TERM USR1 USR2 group:TERM group:USR1; do
+        rm -f log*
+        expect "$(FAKE="wait" signal "$sig" log.ready ./nvlink)" 0 "the exit status after $sig"
+        expect "$(grep -c "received ''${sig#group:}" log)" 1 "$sig received by nvlink"
+      done
+      # In the foreground of a terminal, nvlink shares the wrapper's process group, so signals from the terminal reach
+      # it directly, and aren't forwarded.
+      rm -f log*
+      expect "$(FAKE="wait" signal ctrl-c log.ready ./nvlink)" 0 "the exit status after Ctrl-C"
+      expect "$(grep -c "received INT" log)" 1 "SIGINT received by nvlink after Ctrl-C"
+      expect "$(sed -n 's/^group=//p' log)" shared "nvlink's process group in the foreground of a terminal"
+      rm -f log*
+      expect "$(FAKE=detached signal ctrl-c log.ready ./nvlink)" 0 "the exit status after Ctrl-C"
+      expect "$(grep -c "received INT" log || true)" 0 "SIGINT forwarded to nvlink after Ctrl-C"
+
+      # nvlink doesn't outlive the wrapper.
+      rm -f log*
+      expect "$(FAKE="sleep" signal KILL log.ready ./nvlink)" -9 "how the wrapper exits when killed"
+      for _ in $(seq 50); do
+        kill -0 "$(sed -n 's/^pid=//p' log)" 2> /dev/null || break
+        sleep 0.1
+      done
+      if kill -0 "$(sed -n 's/^pid=//p' log)" 2> /dev/null; then
+        nixErrorLog "nvlink outlived the wrapper"
+        exit 1
+      fi
+
+      # Hashes of store paths are blanked in .note.nv.tkinfo sections, and only there.
+      hash=0123456789abcdfghijklmnpqrsvwxyz
+      printf 'nvlink\0-L ${builtins.storeDir}/%s-x/lib\0' "$hash" > note
+      echo 'int x;' | "$CC" -c -x c - -o empty.o
+      objcopy --add-section .note.nv.tkinfo=note --add-section .other=note empty.o note.o
+      FAKE=write FAKE_CONTENTS=note.o ./nvlink -o scrubbed.o
+      objcopy --dump-section .note.nv.tkinfo=scrubbed --dump-section .other=other scrubbed.o
+      sed "s/$hash/$(printf 'e%.0s' {1..32})/" note > expected
+      cmp scrubbed expected
+      cmp other note
+      # With many sections, the number of sections and the index of the section names are in the first section header.
+      python3 -c '
+      import struct, sys
+      elf = bytearray(open(sys.argv[1], "rb").read())
+      (shoff,) = struct.unpack_from("<Q", elf, 0x28)
+      shnum, shstrndx = struct.unpack_from("<HH", elf, 0x3C)
+      struct.pack_into("<HH", elf, 0x3C, 0, 0xFFFF)  # e_shnum, e_shstrndx (SHN_XINDEX)
+      struct.pack_into("<Q", elf, shoff + 0x20, shnum)  # sh_size
+      struct.pack_into("<I", elf, shoff + 0x28, shstrndx)  # sh_link
+      open(sys.argv[2], "wb").write(elf)
+      ' note.o extended.o
+      readelf --file-header extended.o | grep -F 'Number of section headers:         0 ('
+      FAKE=write FAKE_CONTENTS=extended.o ./nvlink -o scrubbed-extended.o
+      expect "$(grep -a -o -F "$hash" scrubbed-extended.o | wc -l)" 1 "hashes left in a file with many sections"
+      # The output is left as-is if nvlink fails.
+      expect "$(FAKE=write FAKE_CONTENTS=note.o FAKE_STATUS=1 status ./nvlink -o failed.o)" 1 "nvlink's exit status"
+      cmp failed.o note.o
+
+      # Anything else the wrapper doesn't expect fails the link, before nvlink runs where possible.
+      printf 'INPUT(${builtins.storeDir}/%s-x)\n' "$hash" > text
+      FAKE=write FAKE_CONTENTS=text expectFailure "the output isn't an ELF file, but refers to the Nix store" \
+        ./nvlink -o result
+      printf '\x7fELF' > truncated
+      FAKE=write FAKE_CONTENTS=truncated expectFailure "the output is a malformed ELF file" ./nvlink -o result
+      { printf '\x7fELF\x01\x01'; head -c 58 /dev/zero; } > elf32
+      FAKE=write FAKE_CONTENTS=elf32 expectFailure "the output isn't a 64-bit little-endian ELF file" ./nvlink -o result
+      FAKE=exit FAKE_STATUS=0 expectFailure "/dev/null is not a regular file" ./nvlink -o /dev/null
+      echo kept > kept
+      FAKE=exit FAKE_STATUS=0 expectFailure "nvlink didn't write kept" ./nvlink -o kept
+      expect "$(cat kept)" kept "an output nvlink didn't write"
+      rm log
+      FAKE=exit FAKE_STATUS=0 expectFailure "-o is missing its value" ./nvlink -o
+      printf '%s' '-o "unterminated' > unterminated.optf
+      FAKE=exit FAKE_STATUS=0 expectFailure "an options file ends in a backslash or a quotation" \
+        ./nvlink -optf unterminated.optf
+      printf '%s' '-optf self.optf' > self.optf
+      FAKE=exit FAKE_STATUS=0 expectFailure "options files are nested too deeply" ./nvlink -optf self.optf
+      FAKE=exit FAKE_STATUS=0 expectFailure "options file /dev/fd/" ./nvlink -optf <(echo -o result)
+      FAKE=exit FAKE_STATUS=0 expectFailure "options file missing.optf is missing or not a regular file" \
+        ./nvlink -optf missing.optf
+      if [[ -e log ]]; then
+        nixErrorLog "expected nvlink not to run"
+        exit 1
+      fi
+    '').overrideAttrs
+      (prevAttrs: {
+        nativeBuildInputs = prevAttrs.nativeBuildInputs ++ [ python3 ];
+      });
+}
+// lib.optionalAttrs recordsCommandLine {
+  # Link-time optimization also records -nvvmpath, which is in cuda_nvcc.
+  # NOTE: With caller.cu and answer.cu, only ptxas records its command line.
+  nvcc-lto = mkTest "nvcc-lto" ''
+    nvcc -arch="$arch" -rdc=true -dlto gpu-check.cu -L${cudadevrtDir} -o result
+    checkNotes result
+    [[ $(nvlinkOptions result) == *-dlto* ]]
+  '';
+}
+//
+  lib.optionalAttrs (cudaAtLeast "12.8" && cudaOlder "13.0" && !backendStdenv.hostPlatform.isx86_64)
+    {
+      # Clang links relocatable device code by running nvlink from its CUDA path, through clang-nvlink-wrapper, which
+      # also passes Clang's own library directory.
+      # NOTE: Clang 21 fails to parse CUDA 13's headers. On x86_64, the Clang wrapper passes -mtls-dialect=gnu2, which
+      # Clang rejects for the device code.
+      clang-gpu-rdc =
+        let
+          clang = llvmPackages.clang;
+        in
+        (mkTest "clang-gpu-rdc" ''
+          # A CUDA installation laid out as Clang expects, linking to the wrapper as cudatoolkit does.
+          toolkit=$PWD/toolkit
+          mkdir -p "$toolkit/bin" "$toolkit/include"
+          ln -s ${cuda_nvcc}/bin/{*,.nvlink-wrapped} "$toolkit/bin/"
+          ln -s ${cuda_nvcc}/nvvm "$toolkit/nvvm"
+          ln -s ${lib.getLib cuda_cudart}/lib "$toolkit/lib64"
+          for dir in ${
+            lib.concatMapStringsSep " " (p: "${lib.getInclude p}/include") [
+              cccl
+              cuda_cudart
+              cuda_nvcc
+              libcurand
+            ]
+          }; do
+            ln -sf "$dir"/* "$toolkit/include/"
+          done
+          ${lib.getExe' clang "clang++"} -x cuda --cuda-path="$toolkit" --offload-arch="$arch" --offload-new-driver \
+            -fgpu-rdc -Wno-unknown-cuda-version caller.cu answer.cu \
+            -L${cudadevrtDir} -lcudart_static -ldl -lrt -lpthread \
+            -o result
+          checkNotes result
+        '').overrideAttrs
+          (prevAttrs: {
+            # Clang applies them to the device code too, for which some (e.g. zerocallusedregs) are unsupported.
+            hardeningDisable = [ "all" ];
+            disallowedRequisites = prevAttrs.disallowedRequisites ++ [ clang.cc ];
+          });
+    }
diff --git a/pkgs/development/cuda-modules/packages/cuda_nvcc/tests/answer.cu b/pkgs/development/cuda-modules/packages/cuda_nvcc/tests/answer.cu
new file mode 100644
index 000000000000..b5253650b65b
--- /dev/null
+++ b/pkgs/development/cuda-modules/packages/cuda_nvcc/tests/answer.cu
@@ -0,0 +1,3 @@
+// A device function called from caller.cu.
+
+__device__ int answer() { return 42; }
diff --git a/pkgs/development/cuda-modules/packages/cuda_nvcc/tests/caller.cu b/pkgs/development/cuda-modules/packages/cuda_nvcc/tests/caller.cu
new file mode 100644
index 000000000000..642ab4f38328
--- /dev/null
+++ b/pkgs/development/cuda-modules/packages/cuda_nvcc/tests/caller.cu
@@ -0,0 +1,7 @@
+// A kernel calling a device function in answer.cu, which requires relocatable device code (-rdc=true).
+
+__device__ int answer();
+
+__global__ void kernel(int *p) { *p = answer(); }
+
+int main() { kernel<<<1, 1>>>(nullptr); }
diff --git a/pkgs/development/cuda-modules/packages/cuda_nvcc/tests/fake-nvlink b/pkgs/development/cuda-modules/packages/cuda_nvcc/tests/fake-nvlink
new file mode 100755
index 000000000000..ede7470e4572
--- /dev/null
+++ b/pkgs/development/cuda-modules/packages/cuda_nvcc/tests/fake-nvlink
@@ -0,0 +1,30 @@
+#!/usr/bin/env bash
+# A stand-in for nvlink, run by the wrapper: records its arguments and environment in $FAKE_LOG, then acts as $FAKE asks.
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
+  *) echo "fake-nvlink: unknown FAKE=$FAKE" >&2; exit 99 ;;
+esac
diff --git a/pkgs/development/cuda-modules/packages/cuda_nvcc/tests/kernel.cu b/pkgs/development/cuda-modules/packages/cuda_nvcc/tests/kernel.cu
new file mode 100644
index 000000000000..554873bfd28e
--- /dev/null
+++ b/pkgs/development/cuda-modules/packages/cuda_nvcc/tests/kernel.cu
@@ -0,0 +1,5 @@
+// A kernel launched from host code. The tests link programs but don't run them.
+
+__global__ void kernel(int *p) { *p = 42; }
+
+int main() { kernel<<<1, 1>>>(nullptr); }
diff --git a/pkgs/development/cuda-modules/packages/cuda_nvcc/tests/signal.py b/pkgs/development/cuda-modules/packages/cuda_nvcc/tests/signal.py
new file mode 100644
index 000000000000..ed2014162ac3
--- /dev/null
+++ b/pkgs/development/cuda-modules/packages/cuda_nvcc/tests/signal.py
@@ -0,0 +1,44 @@
+"""Runs a command, sends it a signal once <ready> exists, and prints how it exited: its exit status, or minus the signal
+which killed it.
+
+Usage: signal.py <signal> <ready> <command>...
+
+<signal> is a name (e.g. TERM); group:<name>, to run the command in a process group of its own and send the signal to
+the group, as timeout does; ctrl-c, to run the command in a pseudoterminal and type Ctrl-C, which sends SIGINT to its
+foreground process group; or none, to send nothing (<ready> is then ignored).
+"""
+
+import os
+import pty
+import signal
+import subprocess
+import sys
+import time
+
+
+def main() -> None:
+    sig, ready, command = sys.argv[1], sys.argv[2], sys.argv[3:]
+    if sig == "ctrl-c":
+        pid, fd = pty.fork()
+        if pid == 0:
+            os.execvp(command[0], command)
+    else:
+        pid = subprocess.Popen(command, start_new_session=sig.startswith("group:")).pid
+    if sig != "none":
+        deadline = time.monotonic() + 60
+        while not os.path.exists(ready):
+            if time.monotonic() > deadline or os.waitpid(pid, os.WNOHANG)[0] != 0:
+                sys.exit(f"{command[0]} didn't create {ready}")
+            time.sleep(0.05)
+        if sig == "ctrl-c":
+            os.write(fd, b"\x03")
+        elif sig.startswith("group:"):
+            os.killpg(pid, signal.Signals[f"SIG{sig.removeprefix('group:')}"])
+        else:
+            os.kill(pid, signal.Signals[f"SIG{sig}"])
+    _, status = os.waitpid(pid, 0)
+    print(os.waitstatus_to_exitcode(status))
+
+
+if __name__ == "__main__":
+    main()
