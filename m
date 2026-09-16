From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] ocamlPackages.ppx_expect_nobase: init at 0.17.3.2
Date: Wed, 16 Sep 2026 21:56:35 +0000
Message-ID: <564038.patch.6b8836b27d49@nixpkgs.nixlore.dev>
In-Reply-To: <564038@nixpkgs.nixlore.dev>
References: <564038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564038/commits/6b8836b27d49d4edeb558ab7bba8201278f290a8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5)
---
 .../ppx_expect_nobase/default.nix             | 38 +++++++++++++++++++
 pkgs/top-level/ocaml-packages.nix             |  2 +
 2 files changed, 40 insertions(+)
 create mode 100644 pkgs/development/ocaml-modules/ppx_expect_nobase/default.nix

diff --git a/pkgs/development/ocaml-modules/ppx_expect_nobase/default.nix b/pkgs/development/ocaml-modules/ppx_expect_nobase/default.nix
new file mode 100644
index 000000000000..d62be0e75809
--- /dev/null
+++ b/pkgs/development/ocaml-modules/ppx_expect_nobase/default.nix
@@ -0,0 +1,38 @@
+{
+  lib,
+  buildDunePackage,
+  fetchFromGitHub,
+  dune-build-info,
+  ppx_inline_test_nobase,
+  ppxlib,
+  sexplib,
+}:
+
+buildDunePackage (finalAttrs: {
+  pname = "ppx_expect_nobase";
+  version = "0.17.3.2";
+
+  minimalOCamlVersion = "4.14.2";
+
+  src = fetchFromGitHub {
+    owner = "Kakadu";
+    repo = "ppx_expect_nobase";
+    tag = finalAttrs.version;
+    hash = "sha256-tLuq1O+FI8hLRuMrEZKXeDuN+QvMrqF0etkczYZTF5A=";
+  };
+
+  propagatedBuildInputs = [
+    dune-build-info
+    ppx_inline_test_nobase
+    ppxlib
+    sexplib
+  ];
+
+  meta = {
+    description = "Cram like framework for OCaml";
+    homepage = "https://github.com/Kakadu/ppx_expect_nobase";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ wegank ];
+    broken = lib.versionOlder ppxlib.version "0.37";
+  };
+})
diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
index 3106b901b020..90f52060087f 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -1841,6 +1841,8 @@ let
 
         ppx_deriving_yojson = callPackage ../development/ocaml-modules/ppx_deriving_yojson { };
 
+        ppx_expect_nobase = callPackage ../development/ocaml-modules/ppx_expect_nobase { };
+
         ppx_gen_rec = callPackage ../development/ocaml-modules/ppx_gen_rec { };
 
         ppx_import = callPackage ../development/ocaml-modules/ppx_import { };
