From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_14/43]_ocamlPackages.morbig:_disable_for_OCaml_=E2=89=A5?= =?utf-8?q?_5.4?=
Date: Tue, 14 Oct 2025 04:44:28 +0000
Message-ID: <451864.patch.94f636550b55@nixpkgs.nixlore.dev>
In-Reply-To: <451864@nixpkgs.nixlore.dev>
References: <451864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451864/commits/94f636550b55c81b8126468763cb131a48fde7df
X-GitHub-Login: auscyber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ocaml-modules/morbig/default.nix          | 55 ++++++++++---------
 1 file changed, 29 insertions(+), 26 deletions(-)

diff --git a/pkgs/development/ocaml-modules/morbig/default.nix b/pkgs/development/ocaml-modules/morbig/default.nix
index 76150f19cf18..5d95d4eaaf85 100644
--- a/pkgs/development/ocaml-modules/morbig/default.nix
+++ b/pkgs/development/ocaml-modules/morbig/default.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  ocaml,
   buildDunePackage,
   fetchFromGitHub,
   menhir,
@@ -9,34 +10,36 @@
   yojson,
 }:
 
-buildDunePackage rec {
-  pname = "morbig";
-  version = "0.11.0";
+lib.throwIf (lib.versionAtLeast ocaml.version "5.4")
+  "morbig is not available for OCaml ${ocaml.version}"
 
-  src = fetchFromGitHub {
-    owner = "colis-anr";
-    repo = pname;
-    rev = "v${version}";
-    sha256 = "sha256-fOBaJHHP/Imi9UDLflI52OdKDcmMxpl+NH3pfofmv/o=";
-  };
+  buildDunePackage
+  rec {
+    pname = "morbig";
+    version = "0.11.0";
 
-  duneVersion = "3";
+    src = fetchFromGitHub {
+      owner = "colis-anr";
+      repo = pname;
+      rev = "v${version}";
+      hash = "sha256-fOBaJHHP/Imi9UDLflI52OdKDcmMxpl+NH3pfofmv/o=";
+    };
 
-  nativeBuildInputs = [
-    menhir
-  ];
+    nativeBuildInputs = [
+      menhir
+    ];
 
-  propagatedBuildInputs = [
-    menhirLib
-    ppx_deriving_yojson
-    visitors
-    yojson
-  ];
+    propagatedBuildInputs = [
+      menhirLib
+      ppx_deriving_yojson
+      visitors
+      yojson
+    ];
 
-  meta = with lib; {
-    homepage = "https://github.com/colis-anr/${pname}";
-    description = "Static parser for POSIX Shell";
-    license = licenses.gpl3Plus;
-    maintainers = with maintainers; [ niols ];
-  };
-}
+    meta = with lib; {
+      homepage = "https://github.com/colis-anr/${pname}";
+      description = "Static parser for POSIX Shell";
+      license = licenses.gpl3Plus;
+      maintainers = with maintainers; [ niols ];
+    };
+  }
