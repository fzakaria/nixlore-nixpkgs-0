From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] ocamlPackages.ppx_inline_test_nobase: init at 0.17.0.3
Date: Wed, 16 Sep 2026 21:56:34 +0000
Message-ID: <564038.patch.97b0cd7a8fde@nixpkgs.nixlore.dev>
In-Reply-To: <564038@nixpkgs.nixlore.dev>
References: <564038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564038/commits/97b0cd7a8fde18e4fb43b749d93faacd26ec9df0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5)
---
 .../ppx_inline_test_nobase/default.nix        | 36 +++++++++++++++++++
 pkgs/top-level/ocaml-packages.nix             |  2 ++
 2 files changed, 38 insertions(+)
 create mode 100644 pkgs/development/ocaml-modules/ppx_inline_test_nobase/default.nix

diff --git a/pkgs/development/ocaml-modules/ppx_inline_test_nobase/default.nix b/pkgs/development/ocaml-modules/ppx_inline_test_nobase/default.nix
new file mode 100644
index 000000000000..f6ad3d5afdfe
--- /dev/null
+++ b/pkgs/development/ocaml-modules/ppx_inline_test_nobase/default.nix
@@ -0,0 +1,36 @@
+{
+  lib,
+  buildDunePackage,
+  fetchFromGitHub,
+  mtime,
+  ppxlib,
+  sexplib0,
+}:
+
+buildDunePackage (finalAttrs: {
+  pname = "ppx_inline_test_nobase";
+  version = "0.17.0.3";
+
+  minimalOCamlVersion = "4.14.2";
+
+  src = fetchFromGitHub {
+    owner = "Kakadu";
+    repo = "ppx_inline_test_nobase";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-Bsw+jtPfONeiRoAGYhD3Ty9Pu+pUYmg94mGY3cCqqp4=";
+  };
+
+  propagatedBuildInputs = [
+    mtime
+    ppxlib
+    sexplib0
+  ];
+
+  meta = {
+    description = "Syntax extension for writing in-line tests in ocaml code";
+    homepage = "https://github.com/Kakadu/ppx_inline_test_nobase";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ wegank ];
+    broken = lib.versionOlder ppxlib.version "0.37";
+  };
+})
diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
index f3ad8a983596..3106b901b020 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -1845,6 +1845,8 @@ let
 
         ppx_import = callPackage ../development/ocaml-modules/ppx_import { };
 
+        ppx_inline_test_nobase = callPackage ../development/ocaml-modules/ppx_inline_test_nobase { };
+
         ppx_irmin = callPackage ../development/ocaml-modules/irmin/ppx.nix { };
 
         ppx_lun = callPackage ../development/ocaml-modules/lun/ppx.nix { };
