From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ollama{,-cpu,-cuda,-rocm,-vulkan}: migrate overrides to by-name
Date: Thu, 29 Oct 2026 23:43:15 +0000
Message-ID: <580724.patch.e176250278a0@nixpkgs.nixlore.dev>
In-Reply-To: <580724@nixpkgs.nixlore.dev>
References: <580724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580724/commits/e176250278a0199ac80e32c7fffff8fac24f695d
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ol/ollama-cpu/package.nix    | 11 +++++++++++
 pkgs/by-name/ol/ollama-cuda/package.nix   | 11 +++++++++++
 pkgs/by-name/ol/ollama-rocm/package.nix   | 11 +++++++++++
 pkgs/by-name/ol/ollama-vulkan/package.nix | 11 +++++++++++
 pkgs/top-level/all-packages.nix           |  5 -----
 5 files changed, 44 insertions(+), 5 deletions(-)
 create mode 100644 pkgs/by-name/ol/ollama-cpu/package.nix
 create mode 100644 pkgs/by-name/ol/ollama-cuda/package.nix
 create mode 100644 pkgs/by-name/ol/ollama-rocm/package.nix
 create mode 100644 pkgs/by-name/ol/ollama-vulkan/package.nix

diff --git a/pkgs/by-name/ol/ollama-cpu/package.nix b/pkgs/by-name/ol/ollama-cpu/package.nix
new file mode 100644
index 000000000000..466809182aa4
--- /dev/null
+++ b/pkgs/by-name/ol/ollama-cpu/package.nix
@@ -0,0 +1,11 @@
+{
+  ollama,
+  ...
+}@args:
+
+ollama.override (
+  {
+    acceleration = false;
+  }
+  // removeAttrs args [ "ollama" ]
+)
diff --git a/pkgs/by-name/ol/ollama-cuda/package.nix b/pkgs/by-name/ol/ollama-cuda/package.nix
new file mode 100644
index 000000000000..a55c68a36f18
--- /dev/null
+++ b/pkgs/by-name/ol/ollama-cuda/package.nix
@@ -0,0 +1,11 @@
+{
+  ollama,
+  ...
+}@args:
+
+ollama.override (
+  {
+    acceleration = "cuda";
+  }
+  // removeAttrs args [ "ollama" ]
+)
diff --git a/pkgs/by-name/ol/ollama-rocm/package.nix b/pkgs/by-name/ol/ollama-rocm/package.nix
new file mode 100644
index 000000000000..8fcd9d97562e
--- /dev/null
+++ b/pkgs/by-name/ol/ollama-rocm/package.nix
@@ -0,0 +1,11 @@
+{
+  ollama,
+  ...
+}@args:
+
+ollama.override (
+  {
+    acceleration = "rocm";
+  }
+  // removeAttrs args [ "ollama" ]
+)
diff --git a/pkgs/by-name/ol/ollama-vulkan/package.nix b/pkgs/by-name/ol/ollama-vulkan/package.nix
new file mode 100644
index 000000000000..044198587108
--- /dev/null
+++ b/pkgs/by-name/ol/ollama-vulkan/package.nix
@@ -0,0 +1,11 @@
+{
+  ollama,
+  ...
+}@args:
+
+ollama.override (
+  {
+    acceleration = "vulkan";
+  }
+  // removeAttrs args [ "ollama" ]
+)
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index cd1d9625e36e..6bb47252b570 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -370,11 +370,6 @@ with pkgs;
 
   oletools = with python3.pkgs; toPythonApplication oletools;
 
-  ollama-cpu = callPackage ../by-name/ol/ollama/package.nix { acceleration = false; };
-  ollama-rocm = callPackage ../by-name/ol/ollama/package.nix { acceleration = "rocm"; };
-  ollama-cuda = callPackage ../by-name/ol/ollama/package.nix { acceleration = "cuda"; };
-  ollama-vulkan = callPackage ../by-name/ol/ollama/package.nix { acceleration = "vulkan"; };
-
   diffPlugins = (callPackage ../build-support/plugins.nix { }).diffPlugins;
 
   devShellTools = callPackage ../build-support/dev-shell-tools { };
