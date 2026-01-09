From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] ocamlPackages.morbig: use broken instead of throw on incompatible ocaml
Date: Fri, 09 Jan 2026 20:58:58 +0000
Message-ID: <478532.patch.90221290f149@nixpkgs.nixlore.dev>
In-Reply-To: <478532@nixpkgs.nixlore.dev>
References: <478532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478532/commits/90221290f149cd2ffeb7097c969e2fc10e360cab
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ocaml-modules/morbig/default.nix          | 53 +++++++++----------
 1 file changed, 25 insertions(+), 28 deletions(-)

diff --git a/pkgs/development/ocaml-modules/morbig/default.nix b/pkgs/development/ocaml-modules/morbig/default.nix
index 9197c9352e1e..163c3322cbf7 100644
--- a/pkgs/development/ocaml-modules/morbig/default.nix
+++ b/pkgs/development/ocaml-modules/morbig/default.nix
@@ -9,35 +9,32 @@
   visitors,
 }:
 
-lib.throwIf (lib.versionAtLeast ocaml.version "5.4")
-  "morbig is not available for OCaml ${ocaml.version}"
+buildDunePackage rec {
+  pname = "morbig";
+  version = "0.11.0";
 
-  buildDunePackage
-  rec {
-    pname = "morbig";
-    version = "0.11.0";
+  src = fetchFromGitHub {
+    owner = "colis-anr";
+    repo = pname;
+    rev = "v${version}";
+    hash = "sha256-fOBaJHHP/Imi9UDLflI52OdKDcmMxpl+NH3pfofmv/o=";
+  };
 
-    src = fetchFromGitHub {
-      owner = "colis-anr";
-      repo = pname;
-      rev = "v${version}";
-      hash = "sha256-fOBaJHHP/Imi9UDLflI52OdKDcmMxpl+NH3pfofmv/o=";
-    };
+  nativeBuildInputs = [
+    menhir
+  ];
 
-    nativeBuildInputs = [
-      menhir
-    ];
+  propagatedBuildInputs = [
+    menhirLib
+    ppx_deriving_yojson
+    visitors
+  ];
 
-    propagatedBuildInputs = [
-      menhirLib
-      ppx_deriving_yojson
-      visitors
-    ];
-
-    meta = {
-      homepage = "https://github.com/colis-anr/${pname}";
-      description = "Static parser for POSIX Shell";
-      license = lib.licenses.gpl3Plus;
-      maintainers = with lib.maintainers; [ niols ];
-    };
-  }
+  meta = {
+    homepage = "https://github.com/colis-anr/${pname}";
+    description = "Static parser for POSIX Shell";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ niols ];
+    broken = lib.versionAtLeast ocaml.version "5.4";
+  };
+}
