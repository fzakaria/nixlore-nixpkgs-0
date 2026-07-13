From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_ocamlPackages.resource-pooling:_1.2_=E2=86=92_1.3?=
Date: Mon, 13 Jul 2026 08:14:55 +0000
Message-ID: <541351.patch.8403e336442f@nixpkgs.nixlore.dev>
In-Reply-To: <541351@nixpkgs.nixlore.dev>
References: <541351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541351/commits/8403e336442f6806f683223b2ef00ac0020197bb
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ocaml-modules/resource-pooling/default.nix | 18 ++++++++++--------
 1 file changed, 10 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/ocaml-modules/resource-pooling/default.nix b/pkgs/development/ocaml-modules/resource-pooling/default.nix
index aef730c92adf..92d6749a65d0 100644
--- a/pkgs/development/ocaml-modules/resource-pooling/default.nix
+++ b/pkgs/development/ocaml-modules/resource-pooling/default.nix
@@ -2,28 +2,30 @@
   lib,
   fetchFromGitHub,
   buildDunePackage,
-  lwt_log,
+  logs,
+  lwt,
 }:
 
 buildDunePackage (finalAttrs: {
-  version = "1.2";
+  version = "1.3";
   pname = "resource-pooling";
 
-  minimalOCamlVersion = "4.06";
-
   src = fetchFromGitHub {
     owner = "ocsigen";
     repo = "resource-pooling";
-    rev = finalAttrs.version;
-    sha256 = "sha256-GNYPxjMTo7y40y7aQdseuFyeVF/hSCZKXfEaH/WIO9w=";
+    tag = finalAttrs.version;
+    hash = "sha256-DkuFBPobl0HJ/n8N9u086oxiHe8s/KiwQ5pR5n8oKLc=";
   };
 
-  propagatedBuildInputs = [ lwt_log ];
+  propagatedBuildInputs = [
+    logs
+    lwt
+  ];
 
   doCheck = true;
 
   meta = {
-    inherit (finalAttrs.src.meta) homepage;
+    homepage = "https://github.com/ocsigen/resource-pooling/";
     description = "Library for pooling resources like connections, threads, or similar";
     license = lib.licenses.mit;
     maintainers = [ lib.maintainers.vbgl ];
