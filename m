From: "Lucas Ransan" <lucas@ransan.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] colibri2: init at 0.6
Date: Fri, 26 Jun 2026 13:05:44 +0000
Message-ID: <535648.patch.18c78653a1b9@nixpkgs.nixlore.dev>
In-Reply-To: <535648@nixpkgs.nixlore.dev>
References: <535648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535648/commits/18c78653a1b93a23774dd20db927b31b140dfb35
X-GitHub-Login: luc65r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/colibri2/package.nix | 82 ++++++++++++++++++++++++++++
 1 file changed, 82 insertions(+)
 create mode 100644 pkgs/by-name/co/colibri2/package.nix

diff --git a/pkgs/by-name/co/colibri2/package.nix b/pkgs/by-name/co/colibri2/package.nix
new file mode 100644
index 000000000000..7b98d07e4afe
--- /dev/null
+++ b/pkgs/by-name/co/colibri2/package.nix
@@ -0,0 +1,82 @@
+{
+  lib,
+  fetchFromGitLab,
+  ocaml-ng,
+}:
+
+let
+  ocamlPackages = ocaml-ng.ocamlPackages_4_14;
+
+in
+ocamlPackages.buildDunePackage (
+  finalAttrs:
+  let
+    colibrilib = ocamlPackages.buildDunePackage {
+      pname = "colibrilib";
+      inherit (finalAttrs) version src;
+      __structuredAttrs = true;
+
+      propagatedBuildInputs = with ocamlPackages; [
+        zarith
+      ];
+
+      meta = finalAttrs.meta // {
+        description = "A library of domains and propagators proved in Why3";
+      };
+    };
+
+  in
+  {
+    pname = "colibri2";
+    version = "0.6";
+
+    __structuredAttrs = true;
+
+    src = fetchFromGitLab {
+      owner = "pub";
+      repo = "colibrics";
+      domain = "git.frama-c.com";
+      tag = finalAttrs.version;
+      hash = "sha256-xuPFXonA6O/G+14Y3eglBTAtauBPewyYX9OXfEIe/6g=";
+    };
+
+    checkInputs = with ocamlPackages; [
+      ounit2
+    ];
+
+    propagatedBuildInputs = with ocamlPackages; [
+      colibrilib
+      flint
+      cmdliner
+      containers
+      dolmen
+      dolmen_loop
+      dolmen_type
+      dune-build-info
+      farith
+      gen
+      gmap
+      ocamlgraph
+      ocplib-simplex
+      ppx_deriving
+      ppx_hash
+      ppx_here
+      ppx_inline_test
+      ppx_optcomp
+      patricia-tree
+      qcheck-core
+      re
+      trace
+      trace-tef
+      zarith
+      mlcuddidl
+    ];
+
+    meta = {
+      description = "A CP solver for smtlib";
+      homepage = "https://colibri.frama-c.com/";
+      license = lib.licenses.lgpl21Only;
+      maintainers = with lib.maintainers; [ luc65r ];
+    };
+  }
+)
