From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 31/40] wolfram-notebook: move to by-name
Date: Thu, 21 Aug 2025 16:51:44 +0000
Message-ID: <435614.patch.8544538777dd@nixpkgs.nixlore.dev>
In-Reply-To: <435614@nixpkgs.nixlore.dev>
References: <435614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435614/commits/8544538777dd8e698b2b8fc7e016db7cc748c0f9
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../science/math/wolfram-engine/notebook.nix   | 18 ------------------
 pkgs/by-name/wo/wolfram-notebook/package.nix   | 18 ++++++++++++++++++
 pkgs/top-level/all-packages.nix                |  2 --
 3 files changed, 18 insertions(+), 20 deletions(-)
 delete mode 100644 pkgs/applications/science/math/wolfram-engine/notebook.nix
 create mode 100644 pkgs/by-name/wo/wolfram-notebook/package.nix

diff --git a/pkgs/applications/science/math/wolfram-engine/notebook.nix b/pkgs/applications/science/math/wolfram-engine/notebook.nix
deleted file mode 100644
index cf55dade56cb..000000000000
--- a/pkgs/applications/science/math/wolfram-engine/notebook.nix
+++ /dev/null
@@ -1,18 +0,0 @@
-{
-  stdenv,
-  writeScriptBin,
-  jupyter,
-  wolfram-for-jupyter-kernel,
-}:
-
-let
-  wolfram-jupyter = jupyter.override {
-    definitions = {
-      wolfram = wolfram-for-jupyter-kernel.definition;
-    };
-  };
-in
-writeScriptBin "wolfram-notebook" ''
-  #! ${stdenv.shell}
-  ${wolfram-jupyter}/bin/jupyter-notebook
-''
diff --git a/pkgs/by-name/wo/wolfram-notebook/package.nix b/pkgs/by-name/wo/wolfram-notebook/package.nix
new file mode 100644
index 000000000000..cf55dade56cb
--- /dev/null
+++ b/pkgs/by-name/wo/wolfram-notebook/package.nix
@@ -0,0 +1,18 @@
+{
+  stdenv,
+  writeScriptBin,
+  jupyter,
+  wolfram-for-jupyter-kernel,
+}:
+
+let
+  wolfram-jupyter = jupyter.override {
+    definitions = {
+      wolfram = wolfram-for-jupyter-kernel.definition;
+    };
+  };
+in
+writeScriptBin "wolfram-notebook" ''
+  #! ${stdenv.shell}
+  ${wolfram-jupyter}/bin/jupyter-notebook
+''
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 4c0978e95229..738e71256dc3 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -14891,8 +14891,6 @@ with pkgs;
 
   wolfram-for-jupyter-kernel = callPackage ../applications/editors/jupyter-kernels/wolfram { };
 
-  wolfram-notebook = callPackage ../applications/science/math/wolfram-engine/notebook.nix { };
-
   ### SCIENCE/MOLECULAR-DYNAMICS
 
   gromacs = callPackage ../applications/science/molecular-dynamics/gromacs {
