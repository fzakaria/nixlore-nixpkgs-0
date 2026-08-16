From: "sempiternal-aurora" <78790545+sempiternal-aurora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/17] ocamlPackages.ez_subst: init at 0.2.1
Date: Sun, 16 Aug 2026 07:19:47 +0000
Message-ID: <553241.patch.15865553cb97@nixpkgs.nixlore.dev>
In-Reply-To: <553241@nixpkgs.nixlore.dev>
References: <553241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553241/commits/15865553cb97c4d1f9a74a1885722db78c23dbad
X-GitHub-Login: sempiternal-aurora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ocaml-modules/ez_subst/default.nix        | 36 +++++++++++++++++++
 pkgs/top-level/ocaml-packages.nix             |  1 +
 2 files changed, 37 insertions(+)
 create mode 100644 pkgs/development/ocaml-modules/ez_subst/default.nix

diff --git a/pkgs/development/ocaml-modules/ez_subst/default.nix b/pkgs/development/ocaml-modules/ez_subst/default.nix
new file mode 100644
index 000000000000..c530dd3bd665
--- /dev/null
+++ b/pkgs/development/ocaml-modules/ez_subst/default.nix
@@ -0,0 +1,36 @@
+{
+  lib,
+  buildDunePackage,
+  fetchFromGitHub,
+  ppx_expect,
+  ppx_inline_test,
+}:
+
+buildDunePackage (finalAttrs: {
+  pname = "ez_subst";
+  version = "0.2.1";
+
+  minimalOCamlVersion = "4.10";
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "OCamlPro";
+    repo = "ez_subst";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-d0+H9dxLioa9QHnf2mF+MBk563qxc7YBhpmV1A0uv0s=";
+  };
+
+  propagatedBuildInputs = [
+    ppx_inline_test
+    ppx_expect
+  ];
+
+  doCheck = true;
+
+  meta = {
+    description = "Simple substitution module for OCaml";
+    homepage = "https://github.com/OCamlPro/ez_subst";
+    license = lib.licenses.WITH lib.licenses.lgpl21Only lib.licenses.ocamlLgplLinkingException;
+    maintainers = [ lib.maintainers.sempiternal-aurora ];
+  };
+})
diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
index d8cf970eb5a1..fc06363be349 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -611,6 +611,7 @@ let
         extunix = callPackage ../development/ocaml-modules/extunix/default.nix { };
 
         ez_api = callPackage ../development/ocaml-modules/ez_api { };
+        ez_subst = callPackage ../development/ocaml-modules/ez_subst { };
 
         ezgzip = callPackage ../development/ocaml-modules/ezgzip { };
 
