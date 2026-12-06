From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] w3m-nographics: migrate wrapper to by-name
Date: Sun, 06 Dec 2026 21:19:20 +0000
Message-ID: <598464.patch.5bd160ad6d78@nixpkgs.nixlore.dev>
In-Reply-To: <598464@nixpkgs.nixlore.dev>
References: <598464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598464/commits/5bd160ad6d78f57a929f0547914109494b38d456
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/w3/w3m-nographics/package.nix | 9 +++++++++
 pkgs/top-level/all-packages.nix            | 6 ------
 2 files changed, 9 insertions(+), 6 deletions(-)
 create mode 100644 pkgs/by-name/w3/w3m-nographics/package.nix

diff --git a/pkgs/by-name/w3/w3m-nographics/package.nix b/pkgs/by-name/w3/w3m-nographics/package.nix
new file mode 100644
index 000000000000..7af20f4a85dd
--- /dev/null
+++ b/pkgs/by-name/w3/w3m-nographics/package.nix
@@ -0,0 +1,9 @@
+{
+  w3m,
+}:
+
+w3m.override {
+  # Version without X11 or graphics
+  x11Support = false;
+  graphicsSupport = false;
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 6e485164be7b..0244435586d5 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8660,12 +8660,6 @@ with pkgs;
   # Should always be the version with the most features
   w3m-full = w3m;
 
-  # Version without X11 or graphics
-  w3m-nographics = w3m.override {
-    x11Support = false;
-    graphicsSupport = false;
-  };
-
   # Version for batch text processing, not a good browser
   w3m-batch = w3m.override {
     graphicsSupport = false;
