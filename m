From: "3JlOy_PYCCKUI" <3jl0y_pycckui@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] vtm: 0.9.99.61 -> 2026.07.30
Date: Sun, 16 Aug 2026 22:27:31 +0000
Message-ID: <553460.patch.c8161027f912@nixpkgs.nixlore.dev>
In-Reply-To: <553460@nixpkgs.nixlore.dev>
References: <553460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553460/commits/c8161027f912bea1ee0953e28d93af099b3b9c0d
X-GitHub-Login: 3JlOy-PYCCKUi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vt/vtm/package.nix | 27 ++++++++++++++++++++++++---
 1 file changed, 24 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/vt/vtm/package.nix b/pkgs/by-name/vt/vtm/package.nix
index 9ee3f4d11019..f38aa57e7c66 100644
--- a/pkgs/by-name/vt/vtm/package.nix
+++ b/pkgs/by-name/vt/vtm/package.nix
@@ -3,26 +3,47 @@
   stdenv,
   fetchFromGitHub,
   cmake,
+  freetype,
+  harfbuzz,
+  lua5_4,
+  lunasvg,
+  plutovg,
+  stb,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "vtm";
-  version = "0.9.99.61";
+  version = "2026.07.30";
 
   src = fetchFromGitHub {
     owner = "directvt";
     repo = "vtm";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-IlJbJw2c2Zgl+W5Jh01Iga8duiLgl/GurT620IhPh68=";
+    hash = "sha256-ff4JwJzRZKH+XM+iH3v17RkYMOwmxLlk7OzL+1Q5QHw=";
   };
 
   nativeBuildInputs = [
     cmake
   ];
 
+  buildInputs = [
+    freetype
+    harfbuzz
+    lua5_4
+    lunasvg
+    plutovg
+    stb
+  ];
+
+  env.STB_INCLUDE_DIR = "${stb}/include/stb";
+
+  cmakeFlags = [
+    (lib.cmakeBool "FORCE_VENDORED_DEPS" false)
+  ];
+
   meta = {
     description = "Terminal multiplexer with window manager and session sharing";
-    homepage = "https://vtm.netxs.online/";
+    homepage = "https://github.com/directvt/vtm";
     license = lib.licenses.mit;
     mainProgram = "vtm";
     maintainers = [ ];
