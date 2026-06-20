From: "Xavier Araque" <franciscoxa.araquearguello@colaborador.grupoveci.es>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] shellbar: fix derivation for sandboxed builds and address review
Date: Sat, 20 Jun 2026 18:08:24 +0000
Message-ID: <533670.patch.9b4956d2f728@nixpkgs.nixlore.dev>
In-Reply-To: <533670@nixpkgs.nixlore.dev>
References: <533670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533670/commits/9b4956d2f728fb5cefb78e869687f22317d75aa4
X-GitHub-Login: rendergraf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Switch from rec to finalAttrs pattern
- Add __structuredAttrs and strictDeps
- Use tag instead of rev in fetchFromGitHub
- Add missing transitive build inputs (expat, libxdmcp, libsysprof-capture, pcre2)
- Provide ghostty source and zig dependencies for offline/sandboxed builds
- Add rendergraf as maintainer
- Fix formatting (trailing commas)
---
 maintainers/maintainer-list.nix      |  6 +++
 pkgs/by-name/sh/shellbar/package.nix | 62 +++++++++++++++++++++++++---
 2 files changed, 63 insertions(+), 5 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index ba676a0bb320..38cc1c0d2e84 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -23324,6 +23324,12 @@
     githubId = 220211;
     name = "Renato Garcia";
   };
+  rendergraf = {
+    name = "Xavier Araque";
+    email = "xavieraraque@gmail.com";
+    github = "rendergraf";
+    githubId = 5533099;
+  };
   renesat = {
     name = "Ivan Smolyakov";
     email = "smol.ivan97@gmail.com";
diff --git a/pkgs/by-name/sh/shellbar/package.nix b/pkgs/by-name/sh/shellbar/package.nix
index dae327d381c6..9e9d98120712 100644
--- a/pkgs/by-name/sh/shellbar/package.nix
+++ b/pkgs/by-name/sh/shellbar/package.nix
@@ -1,6 +1,13 @@
 { lib
 , stdenv
 , fetchFromGitHub
+, fetchzip
+, fetchurl
+, fetchgit
+, linkFarm
+, runCommand
+, runCommandLocal
+, zstd
 , cmake
 , ninja
 , pkg-config
@@ -15,18 +22,48 @@
 , vulkan-headers
 , vulkan-loader
 , glib
+, expat
+, libxdmcp
+, libsysprof-capture
+, pcre2
 , wrapGAppsHook4
 }:
 
-stdenv.mkDerivation rec {
+let
+  ghosttySrc = fetchFromGitHub {
+    owner = "ghostty-org";
+    repo = "ghostty";
+    rev = "b0f8276658fbcc75318d2125d40146074a3fc505";
+    hash = lib.fakeHash;
+  };
+
+  zigDepsRaw = import "${ghosttySrc}/build.zig.zon.nix" {
+    inherit lib linkFarm fetchzip fetchurl fetchgit zstd;
+    inherit runCommandLocal;
+    zig_0_15 = zig;
+  };
+
+  zigDeps = runCommand "zig-global-cache" { } ''
+    mkdir -p "$out/p"
+    for dep in "${zigDepsRaw}/"*; do
+      if [ -e "$dep" ]; then
+        ln -s "$(readlink -f "$dep")" "$out/p/$(basename "$dep")"
+      fi
+    done
+  '';
+in
+stdenv.mkDerivation (finalAttrs: {
   pname = "shellbar";
   version = "1.9.0";
 
+  __structuredAttrs = true;
+  strictDeps = true;
+
   src = fetchFromGitHub {
     owner = "rendergraf";
     repo = "shellbar";
-    rev = "v${version}";
-    hash = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-2gVUEVS2Kw3HokJwifztcDE7Nhp8E4+exAK9p7X+1FQ=";
   };
 
   nativeBuildInputs = [
@@ -48,17 +85,32 @@ stdenv.mkDerivation rec {
     vulkan-headers
     vulkan-loader
     glib
+    expat
+    libxdmcp
+    libsysprof-capture
+    pcre2
   ];
 
+  postPatch = ''
+    substituteInPlace CMakeLists.txt \
+      --replace-fail 'set(ZIG_NEED_DOWNLOAD TRUE)' 'set(ZIG_NEED_DOWNLOAD TRUE CACHE BOOL "Whether to download Zig")'
+  '';
+
   cmakeFlags = [
     "-DCMAKE_BUILD_TYPE=Release"
+    "-DFETCHCONTENT_SOURCE_DIR_GHOSTTY=${ghosttySrc}"
+    "-DZIG_EXECUTABLE=${zig}/bin/zig"
+    "-DZIG_NEED_DOWNLOAD=FALSE"
   ];
 
+  ZIG_GLOBAL_CACHE_DIR = "${zigDeps}";
+
   meta = with lib; {
     description = "A Ghostty-like terminal emulator with a configurable command toolbar";
     homepage = "https://github.com/rendergraf/shellbar";
     license = licenses.mit;
-    platforms = platforms.linux;
     mainProgram = "shellbar";
+    maintainers = with maintainers; [ rendergraf ];
+    platforms = platforms.linux;
   };
-}
+})
