From: "eymeric" <hatchchien@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sforzando: init at 1.982
Date: Mon, 17 Aug 2026 12:08:39 +0000
Message-ID: <553636.patch.de2febc82ede@nixpkgs.nixlore.dev>
In-Reply-To: <553636@nixpkgs.nixlore.dev>
References: <553636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553636/commits/de2febc82edebdc7b612bacaac03a61bd865da71
X-GitHub-Login: hatch01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

assisted-by: gemini cli
---
 pkgs/by-name/sf/sforzando/package.nix         | 199 ++++++++++++
 pkgs/by-name/sf/sforzando/patch_elf.py        |  43 +++
 .../sf/sforzando/sforzando_redirect.cpp       | 283 ++++++++++++++++++
 3 files changed, 525 insertions(+)
 create mode 100644 pkgs/by-name/sf/sforzando/package.nix
 create mode 100644 pkgs/by-name/sf/sforzando/patch_elf.py
 create mode 100644 pkgs/by-name/sf/sforzando/sforzando_redirect.cpp

diff --git a/pkgs/by-name/sf/sforzando/package.nix b/pkgs/by-name/sf/sforzando/package.nix
new file mode 100644
index 000000000000..b76cd80a5975
--- /dev/null
+++ b/pkgs/by-name/sf/sforzando/package.nix
@@ -0,0 +1,199 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  unzip,
+  dpkg,
+  autoPatchelfHook,
+  alsa-lib,
+  libpulseaudio,
+  libx11,
+  gtkmm3,
+  glibmm_2_4,
+  gtk3,
+  libsigcxx_2_0,
+  glib,
+  pango,
+  cairo,
+  fontconfig,
+  zlib,
+  libpng,
+  curl,
+  libxcb-util,
+  libxcb,
+  libxkbcommon,
+  zenity,
+  patchelf,
+  python3,
+}:
+
+let
+  version = "1.982";
+  srcs = {
+    x86_64-linux = fetchurl {
+      url = "https://sforzando.s3.us-east-1.amazonaws.com/LINUX_plogue-sforzando_${version}_x86_64.zip";
+      hash = "sha256-7ms1T9N1/50M4wgZaD9E07cSof5P9Tx35E3wNtqCqQA=";
+    };
+    aarch64-linux = fetchurl {
+      url = "https://sforzando.s3.us-east-1.amazonaws.com/LINUX_plogue-sforzando_${version}_aarch64.zip";
+      hash = "sha256-vwBWjTcx81xQ1ILldkrRsBr3Z//zSqhRpGtoLJSyy0A=";
+    };
+  };
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "sforzando";
+  inherit version;
+
+  arch = if stdenv.hostPlatform.isAarch64 then "aarch64" else "x86_64";
+
+  src =
+    srcs.${stdenv.hostPlatform.system} or (throw "Unsupported system: ${stdenv.hostPlatform.system}");
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    unzip
+    dpkg
+    autoPatchelfHook
+    patchelf
+    python3
+  ];
+
+  buildInputs = [
+    alsa-lib
+    libpulseaudio
+    libx11
+    gtkmm3
+    glibmm_2_4
+    gtk3
+    libsigcxx_2_0
+    glib
+    pango
+    cairo
+    fontconfig
+    zlib
+    libpng
+    curl
+    libxcb-util
+    libxcb
+    libxkbcommon
+    stdenv.cc.cc.lib
+  ];
+
+  installPhase = ''
+        runHook preInstall
+
+        mkdir -p $out/opt/Plogue
+        mkdir -p $out/lib/vst3
+        mkdir -p $out/lib/clap
+        mkdir -p $out/share/applications
+        mkdir -p $out/share/icons/hicolor/256x256/apps
+        mkdir -p $out/share/doc/sforzando
+
+        # Extract all deb packages from the unzipped source
+        for deb in ../LINUX_plogue-sforzando_${finalAttrs.version}_${finalAttrs.arch}/*.deb; do
+          dpkg -x "$deb" .
+        done
+
+        # Copy files to $out
+        cp -r opt/Plogue/* $out/opt/Plogue/
+        cp -r usr/lib/vst3/* $out/lib/vst3/
+        cp -r usr/lib/clap/* $out/lib/clap/
+        cp -r usr/share/applications/* $out/share/applications/
+        cp -r usr/share/icons/hicolor/* $out/share/icons/hicolor/
+        cp -r usr/share/doc/* $out/share/doc/sforzando/
+
+        # Compile the redirection library
+        mkdir -p $out/lib
+        cp ${./sforzando_redirect.cpp} sforzando_redirect.cpp
+        substituteInPlace sforzando_redirect.cpp \
+          --replace-fail "@out@" "$out" \
+          --replace-fail "@zenity@" "${zenity}" \
+          --replace-fail "@kdialog@" "/var/empty" \
+          --replace-fail "@yad@" "/var/empty"
+
+        cat <<EOF > version.map
+    GLIBC_2.2.5 {
+        global:
+            open;
+            open64;
+            fopen;
+            fopen64;
+            access;
+            __xstat;
+            __xstat64;
+            stat;
+            lstat;
+            __lxstat;
+            __lxstat64;
+            execve;
+            execvp;
+            ac_ess;
+            op_n;
+            fop_n;
+            fop_n64;
+            __xp_at;
+            ex_cve;
+            ex_cvp;
+    };
+
+    GLIBCXX_3.4 {
+        global:
+            _ZNSt13basic_filebufIcSt11char_traitsIcEE4openEPKcSt13_Ios_Openmodx;
+    };
+
+    GLIBCXX_3.4.26 {
+        global:
+            _ZNSt10filesystem6statusERKNS_7__cxx114pathX;
+            _ZNSt10filesystem18create_directoriesERKNS_7__cxx114pathX;
+            _ZNSt10filesystem7__cxx1128recursive_directory_iteratorC1ERKNS0_4pathENS_17directory_optionsEPSt10error_codx;
+            _ZNSt10filesystem9copy_fileERKNS_7__cxx114pathES3_NS_12copy_optionsX;
+    };
+    EOF
+
+        $CXX -shared -fPIC -O2 -std=c++17 sforzando_redirect.cpp -o $out/lib/libsforzando_redirect.so -ldl -Wl,--version-script=version.map
+
+        # Fix paths in .config files
+        substituteInPlace $out/opt/Plogue/Aria/.config \
+          --replace-fail "/opt/Plogue" "$out/opt/Plogue"
+        substituteInPlace $out/opt/Plogue/sforzando/.config \
+          --replace-fail "/opt/Plogue" "$out/opt/Plogue"
+        substituteInPlace $out/opt/Plogue/TableWarp2/.config \
+          --replace-fail "/opt/Plogue" "$out/opt/Plogue"
+
+        # Fix path in desktop file
+        substituteInPlace $out/share/applications/plogue-sforzando.desktop \
+          --replace-fail "/opt/Plogue/sforzando/sforzando" "$out/bin/sforzando"
+
+        # Apply redirection library and patch symbols of all ELF binaries except itself
+        # This renames standard filesystem functions so that Glibc's dynamic linker doesn't bypass
+        # our redirection library when loaded via dlopen (e.g. inside VST hosts like Carla or Ardour).
+        find $out -type f | while read -r file; do
+          if [ "$(basename "$file")" != "libsforzando_redirect.so" ] && patchelf --print-needed "$file" >/dev/null 2>&1; then
+            echo "Applying redirection and symbol patching to ELF binary: $file"
+            patchelf --add-rpath "$out/lib" --add-needed libsforzando_redirect.so "$file"
+            chmod +w "$file"
+            python3 ${./patch_elf.py} "$file"
+          fi
+        done
+
+        # Create standard bin directory with symlink
+        mkdir -p $out/bin
+        ln -s $out/opt/Plogue/sforzando/sforzando $out/bin/sforzando
+
+        runHook postInstall
+  '';
+
+  meta = {
+    description = "Free, highly SFZ 2.0 compliant sample player";
+    homepage = "https://www.plogue.com/products/sforzando.html";
+    license = lib.licenses.unfree;
+    maintainers = with lib.maintainers; [ eymeric ];
+    platforms = [
+      "x86_64-linux"
+      "aarch64-linux"
+    ];
+    mainProgram = "sforzando";
+  };
+})
diff --git a/pkgs/by-name/sf/sforzando/patch_elf.py b/pkgs/by-name/sf/sforzando/patch_elf.py
new file mode 100644
index 000000000000..d21fa476e4ec
--- /dev/null
+++ b/pkgs/by-name/sf/sforzando/patch_elf.py
@@ -0,0 +1,43 @@
+import sys
+
+def patch_file(path, replacements):
+    with open(path, 'rb') as f:
+        data = bytearray(f.read())
+
+    for old, new in replacements.items():
+        assert len(old) == len(new), f"Lengths must match: {old} vs {new}"
+        old_bytes = b'\x00' + old.encode('ascii') + b'\x00'
+        new_bytes = b'\x00' + new.encode('ascii') + b'\x00'
+
+        # We only want to replace unique null-terminated strings
+        # by matching the preceding and succeeding null bytes.
+        offset = 0
+        count = 0
+        while True:
+            offset = data.find(old_bytes, offset)
+            if offset == -1:
+                break
+            data[offset:offset+len(new_bytes)] = new_bytes
+            offset += len(new_bytes) - 1 # Back off by 1 so we don't skip the next string's prefix null byte
+            count += 1
+        print(f"Patched {old} to {new}: {count} occurrences in {path}")
+
+    with open(path, 'wb') as f:
+        f.write(data)
+
+if __name__ == '__main__':
+    path = sys.argv[1]
+    replacements = {
+        'access': 'ac_ess',
+        'fopen': 'fop_n',
+        'fopen64': 'fop_n64',
+        '__xstat': '__xp_at',
+        'execve': 'ex_cve',
+        'execvp': 'ex_cvp',
+        '_ZNSt13basic_filebufIcSt11char_traitsIcEE4openEPKcSt13_Ios_Openmode': '_ZNSt13basic_filebufIcSt11char_traitsIcEE4openEPKcSt13_Ios_Openmodx',
+        '_ZNSt10filesystem6statusERKNS_7__cxx114pathE': '_ZNSt10filesystem6statusERKNS_7__cxx114pathX',
+        '_ZNSt10filesystem18create_directoriesERKNS_7__cxx114pathE': '_ZNSt10filesystem18create_directoriesERKNS_7__cxx114pathX',
+        '_ZNSt10filesystem7__cxx1128recursive_directory_iteratorC1ERKNS0_4pathENS_17directory_optionsEPSt10error_code': '_ZNSt10filesystem7__cxx1128recursive_directory_iteratorC1ERKNS0_4pathENS_17directory_optionsEPSt10error_codx',
+        '_ZNSt10filesystem9copy_fileERKNS_7__cxx114pathES3_NS_12copy_optionsE': '_ZNSt10filesystem9copy_fileERKNS_7__cxx114pathES3_NS_12copy_optionsX',
+    }
+    patch_file(path, replacements)
diff --git a/pkgs/by-name/sf/sforzando/sforzando_redirect.cpp b/pkgs/by-name/sf/sforzando/sforzando_redirect.cpp
new file mode 100644
index 000000000000..e41d0d856adc
--- /dev/null
+++ b/pkgs/by-name/sf/sforzando/sforzando_redirect.cpp
@@ -0,0 +1,283 @@
+#define _GNU_SOURCE
+#include <iostream>
+#include <filesystem>
+#include <string>
+#include <cstring>
+#include <dlfcn.h>
+#include <sys/stat.h>
+#include <limits.h>
+#include <stdarg.h>
+#include <fcntl.h>
+
+namespace fs = std::filesystem;
+
+#define FROM_PATH "/opt/Plogue"
+#define TO_PATH "@out@/opt/Plogue"
+
+#define ZENITY_FROM "/usr/bin/zenity"
+#define ZENITY_TO "@zenity@/bin/zenity"
+
+#define KDIALOG_FROM "/usr/bin/kdialog"
+#define KDIALOG_TO "@kdialog@/bin/kdialog"
+
+#define YAD_FROM "/usr/bin/yad"
+#define YAD_TO "@yad@/bin/yad"
+
+static std::string rewrite(const std::string &path) {
+    if (path.rfind(FROM_PATH, 0) == 0) {
+        std::string rewritten = std::string(TO_PATH) + path.substr(strlen(FROM_PATH));
+        std::cerr << "libsforzando_redirect: REWRITE " << path << " -> " << rewritten << std::endl;
+        return rewritten;
+    }
+    if (path == ZENITY_FROM) {
+        std::cerr << "libsforzando_redirect: REWRITE " << path << " -> " << ZENITY_TO << std::endl;
+        return ZENITY_TO;
+    }
+    if (path == KDIALOG_FROM) {
+        std::cerr << "libsforzando_redirect: REWRITE " << path << " -> " << KDIALOG_TO << std::endl;
+        return KDIALOG_TO;
+    }
+    if (path == YAD_FROM) {
+        std::cerr << "libsforzando_redirect: REWRITE " << path << " -> " << YAD_TO << std::endl;
+        return YAD_TO;
+    }
+    return path;
+}
+
+__attribute__((constructor)) static void init_redirect() {
+    std::cerr << "libsforzando_redirect: CONSTRUCTOR RUNNING!" << std::endl;
+}
+
+static int open_needs_mode(int flags) {
+#ifdef O_TMPFILE
+    return (flags & O_CREAT) || (flags & O_TMPFILE) == O_TMPFILE;
+#else
+    return (flags & O_CREAT);
+#endif
+}
+
+#define LOOKUP(name) \
+    static void *orig_ptr = NULL; \
+    if (!orig_ptr) { \
+        orig_ptr = dlsym(RTLD_NEXT, #name); \
+        if (!orig_ptr) { \
+            void *libc = dlopen("libc.so.6", RTLD_LAZY); \
+            if (libc) orig_ptr = dlsym(libc, #name); \
+        } \
+        if (!orig_ptr) { \
+            std::cerr << "libsforzando_redirect error: cannot find symbol " << #name << std::endl; \
+            abort(); \
+        } \
+    }
+
+#define LOOKUP_CPP(mangled_name) \
+    static void *orig_ptr = NULL; \
+    if (!orig_ptr) { \
+        orig_ptr = dlsym(RTLD_NEXT, #mangled_name); \
+        if (!orig_ptr) { \
+            void *libcpp = dlopen("libstdc++.so.6", RTLD_LAZY); \
+            if (libcpp) orig_ptr = dlsym(libcpp, #mangled_name); \
+        } \
+        if (!orig_ptr) { \
+            std::cerr << "libsforzando_redirect error: cannot find symbol " << #mangled_name << std::endl; \
+            abort(); \
+        } \
+    }
+
+extern "C" {
+
+int open(const char *pathname, int flags, ...) {
+    LOOKUP(open)
+    auto *orig = (int (*)(const char *, int, ...))orig_ptr;
+    std::string r_path = rewrite(pathname);
+    if (open_needs_mode(flags)) {
+        va_list args;
+        va_start(args, flags);
+        mode_t mode = va_arg(args, mode_t);
+        va_end(args);
+        return orig(r_path.c_str(), flags, mode);
+    }
+    return orig(r_path.c_str(), flags);
+}
+
+int open64(const char *pathname, int flags, ...) {
+    LOOKUP(open64)
+    auto *orig = (int (*)(const char *, int, ...))orig_ptr;
+    std::string r_path = rewrite(pathname);
+    if (open_needs_mode(flags)) {
+        va_list args;
+        va_start(args, flags);
+        mode_t mode = va_arg(args, mode_t);
+        va_end(args);
+        return orig(r_path.c_str(), flags, mode);
+    }
+    return orig(r_path.c_str(), flags);
+}
+
+FILE *fopen(const char *pathname, const char *mode) {
+    LOOKUP(fopen)
+    auto *orig = (FILE *(*)(const char *, const char *))orig_ptr;
+    return orig(rewrite(pathname).c_str(), mode);
+}
+
+FILE *fopen64(const char *pathname, const char *mode) {
+    LOOKUP(fopen64)
+    auto *orig = (FILE *(*)(const char *, const char *))orig_ptr;
+    return orig(rewrite(pathname).c_str(), mode);
+}
+
+int access(const char *pathname, int mode) {
+    LOOKUP(access)
+    auto *orig = (int (*)(const char *, int))orig_ptr;
+    return orig(rewrite(pathname).c_str(), mode);
+}
+
+int __xstat(int ver, const char *pathname, struct stat *statbuf) {
+    LOOKUP(__xstat)
+    auto *orig = (int (*)(int, const char *, struct stat *))orig_ptr;
+    return orig(ver, rewrite(pathname).c_str(), statbuf);
+}
+
+int __xstat64(int ver, const char *pathname, void *statbuf) {
+    LOOKUP(__xstat64)
+    auto *orig = (int (*)(int, const char *, void *))orig_ptr;
+    return orig(ver, rewrite(pathname).c_str(), statbuf);
+}
+
+int stat(const char *pathname, struct stat *statbuf) {
+    LOOKUP(stat)
+    auto *orig = (int (*)(const char *, struct stat *))orig_ptr;
+    return orig(rewrite(pathname).c_str(), statbuf);
+}
+
+int lstat(const char *pathname, struct stat *statbuf) {
+    LOOKUP(lstat)
+    auto *orig = (int (*)(const char *, struct stat *))orig_ptr;
+    return orig(rewrite(pathname).c_str(), statbuf);
+}
+
+#ifdef __linux__
+int __lxstat(int ver, const char *pathname, struct stat *statbuf) {
+    LOOKUP(__lxstat)
+    auto *orig = (int (*)(int, const char *, struct stat *))orig_ptr;
+    return orig(ver, rewrite(pathname).c_str(), statbuf);
+}
+
+int __lxstat64(int ver, const char *pathname, void *statbuf) {
+    LOOKUP(__lxstat64)
+    auto *orig = (int (*)(int, const char *, void *))orig_ptr;
+    return orig(ver, rewrite(pathname).c_str(), statbuf);
+}
+#endif
+
+// Intercept std::filesystem::status (renamed to pathX)
+fs::file_status _ZNSt10filesystem6statusERKNS_7__cxx114pathX(const fs::path &p) {
+    LOOKUP_CPP(_ZNSt10filesystem6statusERKNS_7__cxx114pathE)
+    auto *orig = (fs::file_status (*)(const fs::path &))orig_ptr;
+    std::string r_path = rewrite(p.string());
+    return orig(fs::path(r_path));
+}
+
+// Intercept std::filesystem::create_directories (renamed to pathX)
+bool _ZNSt10filesystem18create_directoriesERKNS_7__cxx114pathX(const fs::path &p) {
+    LOOKUP_CPP(_ZNSt10filesystem18create_directoriesERKNS_7__cxx114pathE)
+    auto *orig = (bool (*)(const fs::path &))orig_ptr;
+    std::string r_path = rewrite(p.string());
+    return orig(fs::path(r_path));
+}
+
+// Intercept std::filesystem::recursive_directory_iterator constructor (renamed to error_codx)
+void _ZNSt10filesystem7__cxx1128recursive_directory_iteratorC1ERKNS0_4pathENS_17directory_optionsEPSt10error_codx(
+    void *this_ptr, const fs::path &p, int options, void *ec
+) {
+    LOOKUP_CPP(_ZNSt10filesystem7__cxx1128recursive_directory_iteratorC1ERKNS0_4pathENS_17directory_optionsEPSt10error_code)
+    auto *orig = (void (*)(void *, const fs::path &, int, void *))orig_ptr;
+    std::string r_path = rewrite(p.string());
+    orig(this_ptr, fs::path(r_path), options, ec);
+}
+
+// Intercept std::basic_filebuf::open (renamed to Openmodx)
+void * _ZNSt13basic_filebufIcSt11char_traitsIcEE4openEPKcSt13_Ios_Openmodx(void *this_ptr, const char *pathname, int openmode) {
+    LOOKUP_CPP(_ZNSt13basic_filebufIcSt11char_traitsIcEE4openEPKcSt13_Ios_Openmode)
+    auto *orig = (void *(*)(void *, const char *, int))orig_ptr;
+    std::string r_path = rewrite(pathname);
+    return orig(this_ptr, r_path.c_str(), openmode);
+}
+
+// Intercept std::filesystem::copy_file (renamed to copy_optionsX)
+bool _ZNSt10filesystem9copy_fileERKNS_7__cxx114pathES3_NS_12copy_optionsX(
+    const fs::path &from, const fs::path &to, int options
+) {
+    LOOKUP_CPP(_ZNSt10filesystem9copy_fileERKNS_7__cxx114pathES3_NS_12copy_optionsE)
+    auto *orig = (bool (*)(const fs::path &, const fs::path &, int))orig_ptr;
+    return orig(fs::path(rewrite(from.string())), fs::path(rewrite(to.string())), options);
+}
+
+int execve(const char *pathname, char *const argv[], char *const envp[]) {
+    LOOKUP(execve)
+    auto *orig = (int (*)(const char *, char *const [], char *const []))orig_ptr;
+    std::string r_path = rewrite(pathname);
+    return orig(r_path.c_str(), argv, envp);
+}
+
+int execvp(const char *file, char *const argv[]) {
+    LOOKUP(execvp)
+    auto *orig = (int (*)(const char *, char *const []))orig_ptr;
+    std::string r_path = rewrite(file);
+    return orig(r_path.c_str(), argv);
+}
+
+// Patched counterparts of basic filesystem operations to bypass global scope resolution in dlopen
+int ac_ess(const char *pathname, int mode) {
+    LOOKUP(access)
+    auto *orig = (int (*)(const char *, int))orig_ptr;
+    return orig(rewrite(pathname).c_str(), mode);
+}
+
+int op_n(const char *pathname, int flags, ...) {
+    LOOKUP(open)
+    auto *orig = (int (*)(const char *, int, ...))orig_ptr;
+    std::string r_path = rewrite(pathname);
+    if (open_needs_mode(flags)) {
+        va_list args;
+        va_start(args, flags);
+        mode_t mode = va_arg(args, mode_t);
+        va_end(args);
+        return orig(r_path.c_str(), flags, mode);
+    }
+    return orig(r_path.c_str(), flags);
+}
+
+FILE *fop_n(const char *pathname, const char *mode) {
+    LOOKUP(fopen)
+    auto *orig = (FILE *(*)(const char *, const char *))orig_ptr;
+    return orig(rewrite(pathname).c_str(), mode);
+}
+
+FILE *fop_n64(const char *pathname, const char *mode) {
+    LOOKUP(fopen64)
+    auto *orig = (FILE *(*)(const char *, const char *))orig_ptr;
+    return orig(rewrite(pathname).c_str(), mode);
+}
+
+int __xp_at(int ver, const char *pathname, struct stat *statbuf) {
+    LOOKUP(__xstat)
+    auto *orig = (int (*)(int, const char *, struct stat *))orig_ptr;
+    return orig(ver, rewrite(pathname).c_str(), statbuf);
+}
+
+int ex_cve(const char *pathname, char *const argv[], char *const envp[]) {
+    LOOKUP(execve)
+    auto *orig = (int (*)(const char *, char *const [], char *const []))orig_ptr;
+    std::string r_path = rewrite(pathname);
+    return orig(r_path.c_str(), argv, envp);
+}
+
+int ex_cvp(const char *file, char *const argv[]) {
+    LOOKUP(execvp)
+    auto *orig = (int (*)(const char *, char *const []))orig_ptr;
+    std::string r_path = rewrite(file);
+    return orig(r_path.c_str(), argv);
+}
+
+} // extern "C"
