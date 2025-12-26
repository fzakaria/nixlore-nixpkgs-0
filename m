From: =?utf-8?q?Bj=C3=B8rn_Forsman?= <bjorn.forsman@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 016/100] apk-tools: move to pkgs/by-name
Date: Fri, 26 Dec 2025 18:41:21 +0000
Message-ID: <474396.patch.ddfdc17c2f21@nixpkgs.nixlore.dev>
In-Reply-To: <474396@nixpkgs.nixlore.dev>
References: <474396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474396/commits/ddfdc17c2f2119570a0d670ddfae834f2a5a7de2
X-GitHub-Login: kfiz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ap/apk-tools/package.nix         | 69 +++++++++++++++++++
 .../package-management/apk-tools/default.nix  | 69 -------------------
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 69 insertions(+), 71 deletions(-)
 create mode 100644 pkgs/by-name/ap/apk-tools/package.nix
 delete mode 100644 pkgs/tools/package-management/apk-tools/default.nix

diff --git a/pkgs/by-name/ap/apk-tools/package.nix b/pkgs/by-name/ap/apk-tools/package.nix
new file mode 100644
index 000000000000..8dbd4be4bbe1
--- /dev/null
+++ b/pkgs/by-name/ap/apk-tools/package.nix
@@ -0,0 +1,69 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitLab,
+  pkg-config,
+  scdoc,
+  openssl,
+  zlib,
+  zstd,
+  luaSupport ? stdenv.hostPlatform == stdenv.buildPlatform,
+  lua5_3,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "apk-tools";
+  version = "3.0.3";
+
+  src = fetchFromGitLab {
+    domain = "gitlab.alpinelinux.org";
+    owner = "alpine";
+    repo = "apk-tools";
+    rev = "v${version}";
+    sha256 = "sha256-ydqJiLkz80TQGyf9m/l8HSXfoTAvi0av7LHETk1c0GI=";
+  };
+
+  nativeBuildInputs = [
+    pkg-config
+    scdoc
+  ]
+  ++ lib.optionals luaSupport [
+    lua5_3
+    lua5_3.pkgs.lua-zlib
+  ];
+  buildInputs = [
+    openssl
+    zlib
+    zstd
+  ]
+  ++ lib.optional luaSupport lua5_3;
+  strictDeps = true;
+
+  makeFlags = [
+    "CROSS_COMPILE=${stdenv.cc.targetPrefix}"
+    "SBINDIR=$(out)/bin"
+    "LIBDIR=$(out)/lib"
+    "LUA=${if luaSupport then "lua" else "no"}"
+    "LUA_LIBDIR=$(out)/lib/lua/${lib.versions.majorMinor lua5_3.version}"
+    "MANDIR=$(out)/share/man"
+    "DOCDIR=$(out)/share/doc/apk"
+    "INCLUDEDIR=$(out)/include"
+    "PKGCONFIGDIR=$(out)/lib/pkgconfig"
+  ];
+
+  env.NIX_CFLAGS_COMPILE = toString [
+    "-Wno-error=unused-result"
+    "-Wno-error=deprecated-declarations"
+  ];
+
+  enableParallelBuilding = true;
+
+  meta = {
+    homepage = "https://gitlab.alpinelinux.org/alpine/apk-tools";
+    description = "Alpine Package Keeper";
+    maintainers = [ ];
+    license = lib.licenses.gpl2Only;
+    platforms = lib.platforms.linux;
+    mainProgram = "apk";
+  };
+}
diff --git a/pkgs/tools/package-management/apk-tools/default.nix b/pkgs/tools/package-management/apk-tools/default.nix
deleted file mode 100644
index 8dbd4be4bbe1..000000000000
--- a/pkgs/tools/package-management/apk-tools/default.nix
+++ /dev/null
@@ -1,69 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitLab,
-  pkg-config,
-  scdoc,
-  openssl,
-  zlib,
-  zstd,
-  luaSupport ? stdenv.hostPlatform == stdenv.buildPlatform,
-  lua5_3,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "apk-tools";
-  version = "3.0.3";
-
-  src = fetchFromGitLab {
-    domain = "gitlab.alpinelinux.org";
-    owner = "alpine";
-    repo = "apk-tools";
-    rev = "v${version}";
-    sha256 = "sha256-ydqJiLkz80TQGyf9m/l8HSXfoTAvi0av7LHETk1c0GI=";
-  };
-
-  nativeBuildInputs = [
-    pkg-config
-    scdoc
-  ]
-  ++ lib.optionals luaSupport [
-    lua5_3
-    lua5_3.pkgs.lua-zlib
-  ];
-  buildInputs = [
-    openssl
-    zlib
-    zstd
-  ]
-  ++ lib.optional luaSupport lua5_3;
-  strictDeps = true;
-
-  makeFlags = [
-    "CROSS_COMPILE=${stdenv.cc.targetPrefix}"
-    "SBINDIR=$(out)/bin"
-    "LIBDIR=$(out)/lib"
-    "LUA=${if luaSupport then "lua" else "no"}"
-    "LUA_LIBDIR=$(out)/lib/lua/${lib.versions.majorMinor lua5_3.version}"
-    "MANDIR=$(out)/share/man"
-    "DOCDIR=$(out)/share/doc/apk"
-    "INCLUDEDIR=$(out)/include"
-    "PKGCONFIGDIR=$(out)/lib/pkgconfig"
-  ];
-
-  env.NIX_CFLAGS_COMPILE = toString [
-    "-Wno-error=unused-result"
-    "-Wno-error=deprecated-declarations"
-  ];
-
-  enableParallelBuilding = true;
-
-  meta = {
-    homepage = "https://gitlab.alpinelinux.org/alpine/apk-tools";
-    description = "Alpine Package Keeper";
-    maintainers = [ ];
-    license = lib.licenses.gpl2Only;
-    platforms = lib.platforms.linux;
-    mainProgram = "apk";
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 7773e5f8ac07..d09389be74ff 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1451,8 +1451,6 @@ with pkgs;
 
   angie-console-light = callPackage ../servers/http/angie/console-light.nix { };
 
-  apk-tools = callPackage ../tools/package-management/apk-tools { };
-
   appimage-run = callPackage ../tools/package-management/appimage-run { };
   appimage-run-tests = callPackage ../tools/package-management/appimage-run/test.nix {
     appimage-run = appimage-run.override {
