From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] prooftree: refactor
Date: Thu, 04 Jun 2026 04:36:53 +0000
Message-ID: <527841.patch.a06bebb644ec@nixpkgs.nixlore.dev>
In-Reply-To: <527841@nixpkgs.nixlore.dev>
References: <527841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527841/commits/a06bebb644ec3d823e7d17079401f6b3bfd9ddaa
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Move to pkgs/by-name/
Build with default version of OCaml
Use finalAttrs pattern
Remove unused dependencies

(cherry picked from commit 23bee868d9bc10afa47af2b66c23aa51fc2b8d19)
---
 .../science/logic/prooftree/default.nix       | 58 -------------------
 pkgs/by-name/pr/prooftree/package.nix         | 52 +++++++++++++++++
 pkgs/top-level/all-packages.nix               |  4 --
 3 files changed, 52 insertions(+), 62 deletions(-)
 delete mode 100644 pkgs/applications/science/logic/prooftree/default.nix
 create mode 100644 pkgs/by-name/pr/prooftree/package.nix

diff --git a/pkgs/applications/science/logic/prooftree/default.nix b/pkgs/applications/science/logic/prooftree/default.nix
deleted file mode 100644
index e396aa977968..000000000000
--- a/pkgs/applications/science/logic/prooftree/default.nix
+++ /dev/null
@@ -1,58 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  pkg-config,
-  ncurses,
-  ocamlPackages,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "prooftree";
-  version = "0.14";
-
-  src = fetchurl {
-    url = "https://askra.de/software/prooftree/releases/prooftree-${version}.tar.gz";
-    sha256 = "sha256-nekV2UnjibOk4h0jZ1jV7W5pE/hXWb3fUoLTJb3Jzc0=";
-  };
-
-  strictDeps = true;
-
-  nativeBuildInputs = [
-    pkg-config
-  ]
-  ++ (with ocamlPackages; [
-    ocaml
-    findlib
-    camlp5
-  ]);
-  buildInputs = [ ncurses ] ++ (with ocamlPackages; [ lablgtk ]);
-
-  prefixKey = "--prefix ";
-
-  meta = {
-    description = "Program for proof-tree visualization";
-    mainProgram = "prooftree";
-    longDescription = ''
-      Prooftree is a program for proof-tree visualization during interactive
-      proof development in a theorem prover. It is currently being developed
-      for Coq and Proof General. Prooftree helps against getting lost between
-      different subgoals in interactive proof development. It clearly shows
-      where the current subgoal comes from and thus helps in developing the
-      right plan for solving it.
-
-      Prooftree uses different colors for the already proven subgoals, the
-      current branch in the proof and the still open subgoals. Sequent texts
-      are not displayed in the proof tree itself, but they are shown as a
-      tool-tip when the mouse rests over a sequent symbol. Long proof commands
-      are abbreviated in the tree display, but show up in full length as
-      tool-tip. Both, sequents and proof commands, can be shown in the display
-      below the tree (on single click) or in a separate window (on double or
-      shift-click).
-    '';
-    homepage = "http://askra.de/software/prooftree";
-    platforms = lib.platforms.unix;
-    maintainers = [ lib.maintainers.jwiegley ];
-    license = lib.licenses.gpl3;
-  };
-}
diff --git a/pkgs/by-name/pr/prooftree/package.nix b/pkgs/by-name/pr/prooftree/package.nix
new file mode 100644
index 000000000000..cd60f98d32be
--- /dev/null
+++ b/pkgs/by-name/pr/prooftree/package.nix
@@ -0,0 +1,52 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  ocamlPackages,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "prooftree";
+  version = "0.14";
+
+  src = fetchurl {
+    url = "https://askra.de/software/prooftree/releases/prooftree-${finalAttrs.version}.tar.gz";
+    hash = "sha256-nekV2UnjibOk4h0jZ1jV7W5pE/hXWb3fUoLTJb3Jzc0=";
+  };
+
+  strictDeps = true;
+
+  nativeBuildInputs = with ocamlPackages; [
+    ocaml
+    findlib
+  ];
+  buildInputs = with ocamlPackages; [ lablgtk ];
+
+  prefixKey = "--prefix ";
+
+  meta = {
+    description = "Program for proof-tree visualization";
+    mainProgram = "prooftree";
+    longDescription = ''
+      Prooftree is a program for proof-tree visualization during interactive
+      proof development in a theorem prover. It is currently being developed
+      for Coq and Proof General. Prooftree helps against getting lost between
+      different subgoals in interactive proof development. It clearly shows
+      where the current subgoal comes from and thus helps in developing the
+      right plan for solving it.
+
+      Prooftree uses different colors for the already proven subgoals, the
+      current branch in the proof and the still open subgoals. Sequent texts
+      are not displayed in the proof tree itself, but they are shown as a
+      tool-tip when the mouse rests over a sequent symbol. Long proof commands
+      are abbreviated in the tree display, but show up in full length as
+      tool-tip. Both, sequents and proof commands, can be shown in the display
+      below the tree (on single click) or in a separate window (on double or
+      shift-click).
+    '';
+    homepage = "http://askra.de/software/prooftree";
+    platforms = lib.platforms.unix;
+    maintainers = [ lib.maintainers.jwiegley ];
+    license = lib.licenses.gpl3;
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ef878dc27493..f5386706df28 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11149,10 +11149,6 @@ with pkgs;
     inherit (ocaml-ng.ocamlPackages_4_14_unsafe_string) ocaml camlp4;
   };
 
-  prooftree = callPackage ../applications/science/logic/prooftree {
-    ocamlPackages = ocaml-ng.ocamlPackages_4_12;
-  };
-
   satallax = callPackage ../applications/science/logic/satallax {
     inherit (ocaml-ng.ocamlPackages_4_14) ocaml;
   };
