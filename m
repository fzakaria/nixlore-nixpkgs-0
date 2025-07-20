From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lshw: move override out of top level attributes
Date: Sun, 20 Jul 2025 14:23:41 +0000
Message-ID: <426944.patch.1b06370de93d@nixpkgs.nixlore.dev>
In-Reply-To: <426944@nixpkgs.nixlore.dev>
References: <426944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426944/commits/1b06370de93d33019e891504065a723efe3b3a5b
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

lshw: fix build flags for finalAttrs.
---
 pkgs/by-name/ls/lshw-gui/package.nix | 11 +++++++++++
 pkgs/by-name/ls/lshw/package.nix     |  2 +-
 pkgs/top-level/all-packages.nix      |  2 --
 3 files changed, 12 insertions(+), 3 deletions(-)
 create mode 100644 pkgs/by-name/ls/lshw-gui/package.nix

diff --git a/pkgs/by-name/ls/lshw-gui/package.nix b/pkgs/by-name/ls/lshw-gui/package.nix
new file mode 100644
index 000000000000..81ab2182bf75
--- /dev/null
+++ b/pkgs/by-name/ls/lshw-gui/package.nix
@@ -0,0 +1,11 @@
+{
+  lshw,
+  ...
+}@args:
+
+lshw.override (
+  {
+    withGUI = true;
+  }
+  // removeAttrs args [ "lshw" ]
+)
diff --git a/pkgs/by-name/ls/lshw/package.nix b/pkgs/by-name/ls/lshw/package.nix
index 382ff59018e3..a030466b7889 100644
--- a/pkgs/by-name/ls/lshw/package.nix
+++ b/pkgs/by-name/ls/lshw/package.nix
@@ -20,7 +20,7 @@ stdenv.mkDerivation (finalAttrs: {
   src = fetchFromGitHub {
     owner = "lyonel";
     repo = "lshw";
-    rev = "B.${finalAttrs.version}";
+    tag = "B.${finalAttrs.version}";
     hash = "sha256-4etC7ymMgn1Q4f98DNASv8vn0AT55dYPdacZo6GRDw0=";
   };
 
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 5675f04cf75c..cbf8c98dccd4 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -405,8 +405,6 @@ with pkgs;
 
   inherit (gridlock) nyarr;
 
-  lshw-gui = lshw.override { withGUI = true; };
-
   kdePackages = callPackage ../kde { };
 
   buildcatrust = with python3.pkgs; toPythonApplication buildcatrust;
