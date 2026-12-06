From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] w3m-batch: migrate wrapper to by-name
Date: Sun, 06 Dec 2026 21:19:21 +0000
Message-ID: <598464.patch.d691f5e1a926@nixpkgs.nixlore.dev>
In-Reply-To: <598464@nixpkgs.nixlore.dev>
References: <598464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598464/commits/d691f5e1a9261e91886177324bafad9a30b90f74
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/w3/w3m-batch/package.nix | 12 ++++++++++++
 pkgs/top-level/all-packages.nix       |  8 --------
 2 files changed, 12 insertions(+), 8 deletions(-)
 create mode 100644 pkgs/by-name/w3/w3m-batch/package.nix

diff --git a/pkgs/by-name/w3/w3m-batch/package.nix b/pkgs/by-name/w3/w3m-batch/package.nix
new file mode 100644
index 000000000000..0d48ed735b6f
--- /dev/null
+++ b/pkgs/by-name/w3/w3m-batch/package.nix
@@ -0,0 +1,12 @@
+{
+  w3m,
+  imlib2-nox,
+}:
+
+w3m.override {
+  # Version for batch text processing, not a good browser
+  graphicsSupport = false;
+  mouseSupport = false;
+  x11Support = false;
+  imlib2 = imlib2-nox;
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 0244435586d5..f5c16f44bda8 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8660,14 +8660,6 @@ with pkgs;
   # Should always be the version with the most features
   w3m-full = w3m;
 
-  # Version for batch text processing, not a good browser
-  w3m-batch = w3m.override {
-    graphicsSupport = false;
-    mouseSupport = false;
-    x11Support = false;
-    imlib2 = imlib2-nox;
-  };
-
   wayfirePlugins = recurseIntoAttrs (
     callPackage ../applications/window-managers/wayfire/plugins.nix { }
   );
