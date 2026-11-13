From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_2/2]_ocamlPackages.containers:_3.16_=E2=86=92_3.18?=
Date: Fri, 13 Nov 2026 02:10:22 +0000
Message-ID: <587471.patch.7691b62ca675@nixpkgs.nixlore.dev>
In-Reply-To: <587471@nixpkgs.nixlore.dev>
References: <587471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587471/commits/7691b62ca6752620c25a3f93c9b7ffc8325f1a79
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ocaml-modules/containers/default.nix            | 13 ++-----------
 1 file changed, 2 insertions(+), 11 deletions(-)

diff --git a/pkgs/development/ocaml-modules/containers/default.nix b/pkgs/development/ocaml-modules/containers/default.nix
index c52298ad72af..f507443fe924 100644
--- a/pkgs/development/ocaml-modules/containers/default.nix
+++ b/pkgs/development/ocaml-modules/containers/default.nix
@@ -1,7 +1,6 @@
 {
   lib,
   fetchFromGitHub,
-  fetchpatch,
   buildDunePackage,
   dune-configurator,
   either,
@@ -14,24 +13,16 @@
 }:
 
 buildDunePackage (finalAttrs: {
-  version = "3.16";
+  version = "3.18";
   pname = "containers";
 
   src = fetchFromGitHub {
     owner = "c-cube";
     repo = "ocaml-containers";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-WaHAZRLjaEJUba/I2r3Yof/iUqA3PFUuVbzm88izG1k=";
+    hash = "sha256-1h5Q0PPccd/3wMfV21OdMtcM6LNqEvQHMjEKLBlZsAA=";
   };
 
-  patches = [
-    # Compatibility with qcheck ≥ 0.26
-    (fetchpatch {
-      url = "https://github.com/c-cube/ocaml-containers/commit/3b49ad2a4e8cfe366d0588e1940d626f0e1b8a2d.patch";
-      hash = "sha256-LFe+LtpBBrf82SX57b4iQSvfd9tSXmnfhffjvjcfLpg=";
-    })
-  ];
-
   buildInputs = [ dune-configurator ];
   propagatedBuildInputs = [
     either
