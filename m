From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_why3find:_1.3.0_=E2=86=92_1.3.1?=
Date: Fri, 27 Nov 2026 20:05:24 +0000
Message-ID: <594331.patch.76e9758b2ad3@nixpkgs.nixlore.dev>
In-Reply-To: <594331@nixpkgs.nixlore.dev>
References: <594331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594331/commits/76e9758b2ad387f6515309b3ece8ad217a02feb3
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wh/why3find/package.nix | 14 +++++++++++---
 1 file changed, 11 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/wh/why3find/package.nix b/pkgs/by-name/wh/why3find/package.nix
index edb4f1cbd485..d2b40a43888c 100644
--- a/pkgs/by-name/wh/why3find/package.nix
+++ b/pkgs/by-name/wh/why3find/package.nix
@@ -10,7 +10,7 @@
 
 ocamlPackages.buildDunePackage (finalAttrs: {
   pname = "why3find";
-  version = "1.3.0";
+  version = "1.3.1";
 
   # why3find looks up its dune-site locations in its library directory at
   # runtime, so the library can't be split into a separate "dev" output.
@@ -21,19 +21,23 @@ ocamlPackages.buildDunePackage (finalAttrs: {
     owner = "pub";
     repo = "why3find";
     tag = finalAttrs.version;
-    hash = "sha256-G1Cmmo83Le1WRBTeit2NvyXvWpw0yJtd2kRiGMKSPrs=";
+    hash = "sha256-vDqGp8sznG+QC4T0JpvkGvBY7eIlgfwQTKq/pnGLjDA=";
   };
 
   nativeBuildInputs = lib.optionals stdenv.hostPlatform.isDarwin [
     darwin.sigtool # codesign
   ];
 
+  buildInputs = with ocamlPackages; [
+    cpu
+  ];
+
   propagatedBuildInputs = with ocamlPackages; [
     dune-site
     terminal_size
     why3
     yojson
-    zmq
+    xdg
   ];
 
   doCheck = true;
@@ -43,6 +47,10 @@ ocamlPackages.buildDunePackage (finalAttrs: {
     why3
   ];
 
+  checkInputs = with ocamlPackages; [
+    zmq
+  ];
+
   meta = {
     description = "Why3 Package Manager";
     homepage = "https://git.frama-c.com/pub/why3find";
