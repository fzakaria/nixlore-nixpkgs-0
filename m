From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixbang: migrate to by-name
Date: Tue, 03 Feb 2026 20:53:10 +0000
Message-ID: <486677.patch.fed5d7bfdbef@nixpkgs.nixlore.dev>
In-Reply-To: <486677@nixpkgs.nixlore.dev>
References: <486677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486677/commits/fed5d7bfdbef2f26cefd84a86b8c048e3b289f75
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ni/nixbang/package.nix           | 27 +++++++++++++++++++
 .../tools/misc/nixbang/default.nix            | 27 -------------------
 pkgs/top-level/all-packages.nix               |  4 ---
 3 files changed, 27 insertions(+), 31 deletions(-)
 create mode 100644 pkgs/by-name/ni/nixbang/package.nix
 delete mode 100644 pkgs/development/tools/misc/nixbang/default.nix

diff --git a/pkgs/by-name/ni/nixbang/package.nix b/pkgs/by-name/ni/nixbang/package.nix
new file mode 100644
index 000000000000..c9523899a724
--- /dev/null
+++ b/pkgs/by-name/ni/nixbang/package.nix
@@ -0,0 +1,27 @@
+{
+  lib,
+  python3Packages,
+  fetchFromGitHub,
+}:
+
+python3Packages.buildPythonApplication rec {
+  pname = "nixbang";
+  version = "0.1.2";
+  format = "setuptools";
+  namePrefix = "";
+
+  src = fetchFromGitHub {
+    owner = "madjar";
+    repo = "nixbang";
+    rev = version;
+    sha256 = "1kzk53ry60i814wa6n9y2ni0bcxhbi9p8gdv10b974gf23mhi8vc";
+  };
+
+  meta = {
+    homepage = "https://github.com/madjar/nixbang";
+    description = "Special shebang to run scripts in a nix-shell";
+    mainProgram = "nixbang";
+    maintainers = [ lib.maintainers.madjar ];
+    platforms = lib.platforms.all;
+  };
+}
diff --git a/pkgs/development/tools/misc/nixbang/default.nix b/pkgs/development/tools/misc/nixbang/default.nix
deleted file mode 100644
index d457fecd159b..000000000000
--- a/pkgs/development/tools/misc/nixbang/default.nix
+++ /dev/null
@@ -1,27 +0,0 @@
-{
-  lib,
-  pythonPackages,
-  fetchFromGitHub,
-}:
-
-pythonPackages.buildPythonApplication rec {
-  pname = "nixbang";
-  version = "0.1.2";
-  format = "setuptools";
-  namePrefix = "";
-
-  src = fetchFromGitHub {
-    owner = "madjar";
-    repo = "nixbang";
-    rev = version;
-    sha256 = "1kzk53ry60i814wa6n9y2ni0bcxhbi9p8gdv10b974gf23mhi8vc";
-  };
-
-  meta = {
-    homepage = "https://github.com/madjar/nixbang";
-    description = "Special shebang to run scripts in a nix-shell";
-    mainProgram = "nixbang";
-    maintainers = [ lib.maintainers.madjar ];
-    platforms = lib.platforms.all;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f9c943df90e8..e0033aac36a6 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6002,10 +6002,6 @@ with pkgs;
     )
       haskellPackages.haskell-ci;
 
-  nixbang = callPackage ../development/tools/misc/nixbang {
-    pythonPackages = python3Packages;
-  };
-
   nexusmods-app-unfree = nexusmods-app.override {
     pname = "nexusmods-app-unfree";
     _7zz = _7zz-rar;
