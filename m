From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mtr: migrate to by-name, add mtr-gui variant
Date: Sat, 29 Nov 2025 16:27:04 +0000
Message-ID: <466306.patch.8b42439bdb2e@nixpkgs.nixlore.dev>
In-Reply-To: <466306@nixpkgs.nixlore.dev>
References: <466306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466306/commits/8b42439bdb2ea2254fa0467171ac794676358b3a
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Move mtr from pkgs/tools/networking/mtr/default.nix into pkgs/by-name/mt/mtr/package.nix.
Introduce mtr-gui as a separate by-name package that overrides mtr withGtk = true.
Remove the inline mtr and mtr-gui definitions from all-packages.nix in favor of the
by-name structure for consistency and maintainability.
---
 pkgs/by-name/mt/mtr-gui/package.nix | 7 +++++++
 pkgs/top-level/all-packages.nix     | 2 --
 2 files changed, 7 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/by-name/mt/mtr-gui/package.nix

diff --git a/pkgs/by-name/mt/mtr-gui/package.nix b/pkgs/by-name/mt/mtr-gui/package.nix
new file mode 100644
index 000000000000..e2a48ac62733
--- /dev/null
+++ b/pkgs/by-name/mt/mtr-gui/package.nix
@@ -0,0 +1,7 @@
+{
+  mtr,
+}:
+
+mtr.override {
+  withGtk = true;
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 03992c4bba1c..5ed91d49fae7 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2503,8 +2503,6 @@ with pkgs;
     docbook-xsl = docbook_xsl;
   };
 
-  mtr-gui = mtr.override { withGtk = true; };
-
   multitran = recurseIntoAttrs (
     let
       callPackage = newScope pkgs.multitran;
