From: "Volker Diels-Grabsch" <v@njh.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.ppx_mikmatch: init at 1.3
Date: Sun, 28 Dec 2025 02:02:25 +0000
Message-ID: <474702.patch.2234319e750b@nixpkgs.nixlore.dev>
In-Reply-To: <474702@nixpkgs.nixlore.dev>
References: <474702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474702/commits/2234319e750b8452c0f044e7a5b65d1364ede48e
X-GitHub-Login: vog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ocaml-modules/ppx_mikmatch/default.nix    | 40 +++++++++++++++++++
 pkgs/top-level/ocaml-packages.nix             |  2 +
 2 files changed, 42 insertions(+)
 create mode 100644 pkgs/development/ocaml-modules/ppx_mikmatch/default.nix

diff --git a/pkgs/development/ocaml-modules/ppx_mikmatch/default.nix b/pkgs/development/ocaml-modules/ppx_mikmatch/default.nix
new file mode 100644
index 000000000000..2af11e5a6b9d
--- /dev/null
+++ b/pkgs/development/ocaml-modules/ppx_mikmatch/default.nix
@@ -0,0 +1,40 @@
+{
+  buildDunePackage,
+  fetchurl,
+  lib,
+  menhir,
+  ounit2,
+  ppxlib,
+  re,
+}:
+
+buildDunePackage (finalAttrs: {
+  pname = "ppx_mikmatch";
+  version = "1.3";
+  src = fetchurl {
+    name = "ppx_mikmatch-${finalAttrs.version}.tar.gz";
+    url = "https://codeload.github.com/ahrefs/ppx_mikmatch/tar.gz/refs/tags/${finalAttrs.version}";
+    hash = "sha256-i97gSyutefbJbDZv/yjaeHfV1CU6j3RSaQ1oPjiz8hg=";
+  };
+
+  minimalOCamlVersion = "5.3";
+
+  nativeBuildInputs = [ menhir ];
+  propagatedBuildInputs = [
+    ppxlib
+    re
+  ];
+
+  checkInputs = [ ounit2 ];
+  doCheck = true;
+
+  meta = {
+    description = "Matching Regular Expressions with OCaml Patterns using Mikmatch's syntax";
+    homepage = "https://github.com/ahrefs/ppx_mikmatch";
+    license = lib.licenses.lgpl3Plus;
+    maintainers = [
+      lib.maintainers.vog
+      lib.maintainers.zazedd
+    ];
+  };
+})
diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
index 37710dc75461..ed935aac2bf7 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -1816,6 +1816,8 @@ let
 
         ppx_lun = callPackage ../development/ocaml-modules/lun/ppx.nix { };
 
+        ppx_mikmatch = callPackage ../development/ocaml-modules/ppx_mikmatch { };
+
         ppx_monad = callPackage ../development/ocaml-modules/ppx_monad { };
 
         ppx_repr = callPackage ../development/ocaml-modules/repr/ppx.nix { };
