From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] libxcrypt: migrate to by-name
Date: Sun, 29 Nov 2026 17:04:50 +0000
Message-ID: <595130.patch.a7f6b16772d4@nixpkgs.nixlore.dev>
In-Reply-To: <595130@nixpkgs.nixlore.dev>
References: <595130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595130/commits/a7f6b16772d45daecb6eef1c293a35fab34f8a08
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../li/libxcrypt/check_passthru_matches.py    |  70 +++++++++++
 .../li/libxcrypt/fix-symver-on-non-elf.patch  |  26 ++++
 pkgs/by-name/li/libxcrypt/package.nix         | 119 ++++++++++++++++++
 .../libxcrypt/check_passthru_matches.py       |  70 -----------
 .../libraries/libxcrypt/default.nix           | 119 ------------------
 .../libxcrypt/fix-symver-on-non-elf.patch     |  26 ----
 pkgs/top-level/all-packages.nix               |   1 -
 7 files changed, 215 insertions(+), 216 deletions(-)
 create mode 100644 pkgs/by-name/li/libxcrypt/check_passthru_matches.py
 create mode 100644 pkgs/by-name/li/libxcrypt/fix-symver-on-non-elf.patch
 create mode 100644 pkgs/by-name/li/libxcrypt/package.nix
 delete mode 100644 pkgs/development/libraries/libxcrypt/check_passthru_matches.py
 delete mode 100644 pkgs/development/libraries/libxcrypt/default.nix
 delete mode 100644 pkgs/development/libraries/libxcrypt/fix-symver-on-non-elf.patch

diff --git a/pkgs/by-name/li/libxcrypt/check_passthru_matches.py b/pkgs/by-name/li/libxcrypt/check_passthru_matches.py
new file mode 100644
index 000000000000..ebe728e9a69b
--- /dev/null
+++ b/pkgs/by-name/li/libxcrypt/check_passthru_matches.py
@@ -0,0 +1,70 @@
+import tarfile
+import sys
+
+
+def process_columns(line: list[str]) -> tuple[str, list[str]]:
+    match line:
+        case [name, h_prefix, nrbytes, flags]:
+            return (h_prefix, flags.lower().split(","))
+        case other:
+            raise Exception("Unsupported hashes.conf line format", other)
+
+
+def find_tar_file(tar: tarfile.TarFile, requested_name: str):
+    """Attempts to find a single file with given name in tarball."""
+    all_names = tar.getnames()
+
+    if requested_name in all_names:
+        return requested_name
+
+    requested_suffix = f"/{requested_name}"
+    candidate_names = [name for name in all_names if name.endswith(requested_suffix)]
+    match candidate_names:
+        case [real_name]:
+            return real_name
+        case other:
+            raise KeyError(
+                f"Could not locate a single {requested_name} in the contents of the tarball."
+            )
+
+
+hashes_path = "lib/hashes.conf"
+
+
+def main() -> None:
+    match sys.argv:
+        case [_name, src, enable_hashes, "--", *enabled_crypt_scheme_ids]:
+            pass
+        case other:
+            raise Exception(
+                "Incorrect number of arguments. Usage: check_passthru_matches.py <src> <enable_hashes> -- <enabled_crypt_scheme_ids...>"
+            )
+
+    with tarfile.open(src, "r") as tar:
+        real_hashes_path = find_tar_file(tar, hashes_path)
+        config = tar.extractfile(real_hashes_path).read().decode("utf-8")
+
+    formats = [
+        process_columns(columns)
+        for line in config.splitlines()
+        if not line.startswith("#") and len(columns := line.split()) > 0
+    ]
+    expected_supported_formats = set(
+        prefix
+        for (prefix, flags) in formats
+        if enable_hashes in flags or enable_hashes == "all"
+    )
+    passthru_supported_schemes = set(
+        f"${scheme}$" for scheme in enabled_crypt_scheme_ids
+    )
+
+    assert (
+        len(expected_supported_formats - passthru_supported_schemes) == 0
+    ), f"libxcrypt package enables the following crypt schemes that are not listed in passthru.enabledCryptSchemeIds: {expected_supported_formats - passthru_supported_schemes}"
+    assert (
+        len(passthru_supported_schemes - expected_supported_formats) == 0
+    ), f"libxcrypt package lists the following crypt schemes in passthru.enabledCryptSchemeIds that are not supported: {passthru_supported_schemes - expected_supported_formats}"
+
+
+if __name__ == "__main__":
+    main()
diff --git a/pkgs/by-name/li/libxcrypt/fix-symver-on-non-elf.patch b/pkgs/by-name/li/libxcrypt/fix-symver-on-non-elf.patch
new file mode 100644
index 000000000000..0f5f298d3380
--- /dev/null
+++ b/pkgs/by-name/li/libxcrypt/fix-symver-on-non-elf.patch
@@ -0,0 +1,26 @@
+From 2806cc84abb7bf6aa9d9ff062944d664ab644127 Mon Sep 17 00:00:00 2001
+From: David McFarland <corngood@gmail.com>
+Date: Fri, 2 Jan 2026 13:09:02 -0400
+Subject: [PATCH] Fix compilation on Cygwin
+
+Cygwin uses COFF like Windows, so it needs the symver stub.
+---
+ lib/crypt-port.h | 2 +-
+ 1 file changed, 1 insertion(+), 1 deletion(-)
+
+diff --git a/lib/crypt-port.h b/lib/crypt-port.h
+index 23c7efa..0c90ade 100644
+--- a/lib/crypt-port.h
++++ b/lib/crypt-port.h
+@@ -205,7 +205,7 @@ extern size_t strcpy_or_abort (void *dst, size_t d_size, const void *src);
+   __asm__(".globl _" extstr);                           \
+   __asm__(".set _" extstr ", _" #intname)
+ 
+-#elif defined _WIN32
++#elif defined _WIN32 || defined __CYGWIN__
+ 
+ /* .symver is only supported for ELF format, Windows uses COFF/PE */
+ # define symver_set(extstr, intname, version, mode)
+-- 
+2.51.2
+
diff --git a/pkgs/by-name/li/libxcrypt/package.nix b/pkgs/by-name/li/libxcrypt/package.nix
new file mode 100644
index 000000000000..52fe50a5a980
--- /dev/null
+++ b/pkgs/by-name/li/libxcrypt/package.nix
@@ -0,0 +1,119 @@
+{
+  lib,
+  stdenv,
+  buildPackages,
+  # Update the enabled crypt scheme ids in passthru when the enabled hashes change
+  enableHashes ? "strong",
+  nixosTests,
+  runCommand,
+  python3,
+}:
+let
+  fetchurl = stdenv.fetchurlBoot;
+  perl = buildPackages.perl.override {
+    enableCrypt = false;
+    fetchurl = stdenv.fetchurlBoot;
+  };
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "libxcrypt";
+  version = "4.5.2";
+
+  src = fetchurl {
+    url = "https://github.com/besser82/libxcrypt/releases/download/v${finalAttrs.version}/libxcrypt-${finalAttrs.version}.tar.xz";
+    hash = "sha256-cVE6McAaQovM1TZ6Mv2V8RXW2sUPtbYMd51ceUKuwHE=";
+  };
+
+  patches = [
+    # https://github.com/besser82/libxcrypt/pull/221
+    ./fix-symver-on-non-elf.patch
+  ];
+
+  # this could be accomplished by updateAutotoolsGnuConfigScriptsHook, but that causes infinite recursion
+  # necessary for FreeBSD code path in configure
+  postPatch = ''
+    substituteInPlace ./build-aux/m4-autogen/config.guess --replace-fail /usr/bin/uname uname
+  '';
+
+  outputs = [
+    "out"
+    "man"
+  ];
+
+  configureFlags = [
+    "--enable-hashes=${enableHashes}"
+    "--enable-obsolete-api=glibc"
+    "--disable-failure-tokens"
+    # required for musl, android, march=native
+    "--disable-werror"
+  ]
+  ++ lib.optional stdenv.hostPlatform.isCygwin "--disable-symvers";
+
+  makeFlags =
+    let
+      lld17Plus = stdenv.cc.bintools.isLLVM && lib.versionAtLeast stdenv.cc.bintools.version "17";
+    in
+    [ ]
+    # fixes: can't build x86_64-w64-mingw32 shared library unless -no-undefined is specified
+    ++ lib.optionals stdenv.hostPlatform.isPE [ "LDFLAGS+=-no-undefined" ]
+
+    # lld 17 sets `--no-undefined-version` by default and `libxcrypt`'s
+    # version script unconditionally lists legacy compatibility symbols, even
+    # when not exported: https://github.com/besser82/libxcrypt/issues/181
+    ++ lib.optionals lld17Plus [ "LDFLAGS+=-Wl,--undefined-version" ];
+
+  nativeBuildInputs = [
+    perl
+  ];
+
+  strictDeps = true;
+
+  enableParallelBuilding = true;
+
+  doCheck = true;
+
+  passthru = {
+    tests = {
+      inherit (nixosTests) login shadow;
+
+      passthruMatches = runCommand "libxcrypt-test-passthru-matches" { } ''
+        ${python3.interpreter} -P "${./check_passthru_matches.py}" ${
+          lib.escapeShellArgs (
+            [
+              finalAttrs.src
+              enableHashes
+              "--"
+            ]
+            ++ finalAttrs.passthru.enabledCryptSchemeIds
+          )
+        }
+        touch "$out"
+      '';
+    };
+    enabledCryptSchemeIds = [
+      # https://github.com/besser82/libxcrypt/blob/v4.5.0/lib/hashes.conf
+      "y" # yescrypt
+      "gy" # gost_yescrypt
+      "sm3y" # sm3_yescrypt
+      "7" # scrypt
+      "2b" # bcrypt
+      "2y" # bcrypt_y
+      "2a" # bcrypt_a
+      "6" # sha512crypt
+    ];
+  };
+
+  __structuredAttrs = true;
+
+  meta = {
+    changelog = "https://github.com/besser82/libxcrypt/blob/v${finalAttrs.version}/NEWS";
+    description = "Extended crypt library for descrypt, md5crypt, bcrypt, and others";
+    homepage = "https://github.com/besser82/libxcrypt/";
+    platforms = lib.platforms.all;
+    maintainers = with lib.maintainers; [
+      dottedmag
+      hexa
+    ];
+    license = lib.licenses.lgpl21Plus;
+  };
+})
diff --git a/pkgs/development/libraries/libxcrypt/check_passthru_matches.py b/pkgs/development/libraries/libxcrypt/check_passthru_matches.py
deleted file mode 100644
index ebe728e9a69b..000000000000
--- a/pkgs/development/libraries/libxcrypt/check_passthru_matches.py
+++ /dev/null
@@ -1,70 +0,0 @@
-import tarfile
-import sys
-
-
-def process_columns(line: list[str]) -> tuple[str, list[str]]:
-    match line:
-        case [name, h_prefix, nrbytes, flags]:
-            return (h_prefix, flags.lower().split(","))
-        case other:
-            raise Exception("Unsupported hashes.conf line format", other)
-
-
-def find_tar_file(tar: tarfile.TarFile, requested_name: str):
-    """Attempts to find a single file with given name in tarball."""
-    all_names = tar.getnames()
-
-    if requested_name in all_names:
-        return requested_name
-
-    requested_suffix = f"/{requested_name}"
-    candidate_names = [name for name in all_names if name.endswith(requested_suffix)]
-    match candidate_names:
-        case [real_name]:
-            return real_name
-        case other:
-            raise KeyError(
-                f"Could not locate a single {requested_name} in the contents of the tarball."
-            )
-
-
-hashes_path = "lib/hashes.conf"
-
-
-def main() -> None:
-    match sys.argv:
-        case [_name, src, enable_hashes, "--", *enabled_crypt_scheme_ids]:
-            pass
-        case other:
-            raise Exception(
-                "Incorrect number of arguments. Usage: check_passthru_matches.py <src> <enable_hashes> -- <enabled_crypt_scheme_ids...>"
-            )
-
-    with tarfile.open(src, "r") as tar:
-        real_hashes_path = find_tar_file(tar, hashes_path)
-        config = tar.extractfile(real_hashes_path).read().decode("utf-8")
-
-    formats = [
-        process_columns(columns)
-        for line in config.splitlines()
-        if not line.startswith("#") and len(columns := line.split()) > 0
-    ]
-    expected_supported_formats = set(
-        prefix
-        for (prefix, flags) in formats
-        if enable_hashes in flags or enable_hashes == "all"
-    )
-    passthru_supported_schemes = set(
-        f"${scheme}$" for scheme in enabled_crypt_scheme_ids
-    )
-
-    assert (
-        len(expected_supported_formats - passthru_supported_schemes) == 0
-    ), f"libxcrypt package enables the following crypt schemes that are not listed in passthru.enabledCryptSchemeIds: {expected_supported_formats - passthru_supported_schemes}"
-    assert (
-        len(passthru_supported_schemes - expected_supported_formats) == 0
-    ), f"libxcrypt package lists the following crypt schemes in passthru.enabledCryptSchemeIds that are not supported: {passthru_supported_schemes - expected_supported_formats}"
-
-
-if __name__ == "__main__":
-    main()
diff --git a/pkgs/development/libraries/libxcrypt/default.nix b/pkgs/development/libraries/libxcrypt/default.nix
deleted file mode 100644
index 52fe50a5a980..000000000000
--- a/pkgs/development/libraries/libxcrypt/default.nix
+++ /dev/null
@@ -1,119 +0,0 @@
-{
-  lib,
-  stdenv,
-  buildPackages,
-  # Update the enabled crypt scheme ids in passthru when the enabled hashes change
-  enableHashes ? "strong",
-  nixosTests,
-  runCommand,
-  python3,
-}:
-let
-  fetchurl = stdenv.fetchurlBoot;
-  perl = buildPackages.perl.override {
-    enableCrypt = false;
-    fetchurl = stdenv.fetchurlBoot;
-  };
-in
-stdenv.mkDerivation (finalAttrs: {
-  pname = "libxcrypt";
-  version = "4.5.2";
-
-  src = fetchurl {
-    url = "https://github.com/besser82/libxcrypt/releases/download/v${finalAttrs.version}/libxcrypt-${finalAttrs.version}.tar.xz";
-    hash = "sha256-cVE6McAaQovM1TZ6Mv2V8RXW2sUPtbYMd51ceUKuwHE=";
-  };
-
-  patches = [
-    # https://github.com/besser82/libxcrypt/pull/221
-    ./fix-symver-on-non-elf.patch
-  ];
-
-  # this could be accomplished by updateAutotoolsGnuConfigScriptsHook, but that causes infinite recursion
-  # necessary for FreeBSD code path in configure
-  postPatch = ''
-    substituteInPlace ./build-aux/m4-autogen/config.guess --replace-fail /usr/bin/uname uname
-  '';
-
-  outputs = [
-    "out"
-    "man"
-  ];
-
-  configureFlags = [
-    "--enable-hashes=${enableHashes}"
-    "--enable-obsolete-api=glibc"
-    "--disable-failure-tokens"
-    # required for musl, android, march=native
-    "--disable-werror"
-  ]
-  ++ lib.optional stdenv.hostPlatform.isCygwin "--disable-symvers";
-
-  makeFlags =
-    let
-      lld17Plus = stdenv.cc.bintools.isLLVM && lib.versionAtLeast stdenv.cc.bintools.version "17";
-    in
-    [ ]
-    # fixes: can't build x86_64-w64-mingw32 shared library unless -no-undefined is specified
-    ++ lib.optionals stdenv.hostPlatform.isPE [ "LDFLAGS+=-no-undefined" ]
-
-    # lld 17 sets `--no-undefined-version` by default and `libxcrypt`'s
-    # version script unconditionally lists legacy compatibility symbols, even
-    # when not exported: https://github.com/besser82/libxcrypt/issues/181
-    ++ lib.optionals lld17Plus [ "LDFLAGS+=-Wl,--undefined-version" ];
-
-  nativeBuildInputs = [
-    perl
-  ];
-
-  strictDeps = true;
-
-  enableParallelBuilding = true;
-
-  doCheck = true;
-
-  passthru = {
-    tests = {
-      inherit (nixosTests) login shadow;
-
-      passthruMatches = runCommand "libxcrypt-test-passthru-matches" { } ''
-        ${python3.interpreter} -P "${./check_passthru_matches.py}" ${
-          lib.escapeShellArgs (
-            [
-              finalAttrs.src
-              enableHashes
-              "--"
-            ]
-            ++ finalAttrs.passthru.enabledCryptSchemeIds
-          )
-        }
-        touch "$out"
-      '';
-    };
-    enabledCryptSchemeIds = [
-      # https://github.com/besser82/libxcrypt/blob/v4.5.0/lib/hashes.conf
-      "y" # yescrypt
-      "gy" # gost_yescrypt
-      "sm3y" # sm3_yescrypt
-      "7" # scrypt
-      "2b" # bcrypt
-      "2y" # bcrypt_y
-      "2a" # bcrypt_a
-      "6" # sha512crypt
-    ];
-  };
-
-  __structuredAttrs = true;
-
-  meta = {
-    changelog = "https://github.com/besser82/libxcrypt/blob/v${finalAttrs.version}/NEWS";
-    description = "Extended crypt library for descrypt, md5crypt, bcrypt, and others";
-    homepage = "https://github.com/besser82/libxcrypt/";
-    platforms = lib.platforms.all;
-    maintainers = with lib.maintainers; [
-      dottedmag
-      hexa
-    ];
-    license = lib.licenses.lgpl21Plus;
-  };
-})
diff --git a/pkgs/development/libraries/libxcrypt/fix-symver-on-non-elf.patch b/pkgs/development/libraries/libxcrypt/fix-symver-on-non-elf.patch
deleted file mode 100644
index 0f5f298d3380..000000000000
--- a/pkgs/development/libraries/libxcrypt/fix-symver-on-non-elf.patch
+++ /dev/null
@@ -1,26 +0,0 @@
-From 2806cc84abb7bf6aa9d9ff062944d664ab644127 Mon Sep 17 00:00:00 2001
-From: David McFarland <corngood@gmail.com>
-Date: Fri, 2 Jan 2026 13:09:02 -0400
-Subject: [PATCH] Fix compilation on Cygwin
-
-Cygwin uses COFF like Windows, so it needs the symver stub.
----
- lib/crypt-port.h | 2 +-
- 1 file changed, 1 insertion(+), 1 deletion(-)
-
-diff --git a/lib/crypt-port.h b/lib/crypt-port.h
-index 23c7efa..0c90ade 100644
---- a/lib/crypt-port.h
-+++ b/lib/crypt-port.h
-@@ -205,7 +205,7 @@ extern size_t strcpy_or_abort (void *dst, size_t d_size, const void *src);
-   __asm__(".globl _" extstr);                           \
-   __asm__(".set _" extstr ", _" #intname)
- 
--#elif defined _WIN32
-+#elif defined _WIN32 || defined __CYGWIN__
- 
- /* .symver is only supported for ELF format, Windows uses COFF/PE */
- # define symver_set(extstr, intname, version, mode)
--- 
-2.51.2
-
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 5e53ea1fb203..06fa3da0a926 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5630,7 +5630,6 @@ with pkgs;
 
   libwpd_08 = callPackage ../development/libraries/libwpd/0.8.nix { };
 
-  libxcrypt = callPackage ../development/libraries/libxcrypt { };
   libxcrypt-legacy = libxcrypt.override { enableHashes = "all"; };
 
   libxkbcommon = libxkbcommon_8;
