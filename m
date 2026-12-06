From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] w3m-nox: migrate wrapper to by-name
Date: Sun, 06 Dec 2026 21:19:19 +0000
Message-ID: <598464.patch.dcbf01e8194c@nixpkgs.nixlore.dev>
In-Reply-To: <598464@nixpkgs.nixlore.dev>
References: <598464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598464/commits/dcbf01e8194c9fd2bb37209407df05d9bec5a84d
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/w3/w3m-nox/package.nix | 10 ++++++++++
 pkgs/top-level/all-packages.nix     |  6 ------
 2 files changed, 10 insertions(+), 6 deletions(-)
 create mode 100644 pkgs/by-name/w3/w3m-nox/package.nix

diff --git a/pkgs/by-name/w3/w3m-nox/package.nix b/pkgs/by-name/w3/w3m-nox/package.nix
new file mode 100644
index 000000000000..763c22a73b28
--- /dev/null
+++ b/pkgs/by-name/w3/w3m-nox/package.nix
@@ -0,0 +1,10 @@
+{
+  w3m,
+  imlib2-nox,
+}:
+
+w3m.override {
+  # Version without X11
+  x11Support = false;
+  imlib2 = imlib2-nox;
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 15a349229925..6e485164be7b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8660,12 +8660,6 @@ with pkgs;
   # Should always be the version with the most features
   w3m-full = w3m;
 
-  # Version without X11
-  w3m-nox = w3m.override {
-    x11Support = false;
-    imlib2 = imlib2-nox;
-  };
-
   # Version without X11 or graphics
   w3m-nographics = w3m.override {
     x11Support = false;
