From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] {gpsbabel,gpsbabelfe}: Migrate package and override to by-name
Date: Fri, 12 Sep 2025 14:21:03 +0000
Message-ID: <442386.patch.d47b9ddf3603@nixpkgs.nixlore.dev>
In-Reply-To: <442386@nixpkgs.nixlore.dev>
References: <442386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442386/commits/d47b9ddf36036e7383ac23a28c03322efb48990b
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gp/gpsbabel-gui/package.nix | 8 ++++++++
 pkgs/top-level/all-packages.nix          | 5 -----
 2 files changed, 8 insertions(+), 5 deletions(-)
 create mode 100644 pkgs/by-name/gp/gpsbabel-gui/package.nix

diff --git a/pkgs/by-name/gp/gpsbabel-gui/package.nix b/pkgs/by-name/gp/gpsbabel-gui/package.nix
new file mode 100644
index 000000000000..fbe93d1775cd
--- /dev/null
+++ b/pkgs/by-name/gp/gpsbabel-gui/package.nix
@@ -0,0 +1,8 @@
+{
+  gpsbabel,
+}:
+
+gpsbabel.override {
+  withGUI = true;
+  withDoc = true;
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 4d29198a9a87..fe709e997625 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9892,11 +9892,6 @@ with pkgs;
 
   q4wine = kdePackages.callPackage ../applications/misc/q4wine { };
 
-  gpsbabel-gui = gpsbabel.override {
-    withGUI = true;
-    withDoc = true;
-  };
-
   guvcview = libsForQt5.callPackage ../os-specific/linux/guvcview { };
 
   hachoir = with python3Packages; toPythonApplication hachoir;
