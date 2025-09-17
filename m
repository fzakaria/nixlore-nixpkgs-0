From: "Ivan Mincik" <ivan.mincik@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.cryptoparser: fix directories exclude from python package
Date: Wed, 17 Sep 2025 12:30:01 +0000
Message-ID: <443724.patch.f1966361b680@nixpkgs.nixlore.dev>
In-Reply-To: <443724@nixpkgs.nixlore.dev>
References: <443724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443724/commits/f1966361b6803f5818053f66a5e9e02946f6bb70
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* correctly exclude submodules directory
* also exclude docs directory
---
 .../python-modules/cryptoparser/default.nix   |  5 ++++
 .../cryptoparser/fix-dirs-exclude.patch       | 27 +++++++++++++++++++
 2 files changed, 32 insertions(+)
 create mode 100644 pkgs/development/python-modules/cryptoparser/fix-dirs-exclude.patch

diff --git a/pkgs/development/python-modules/cryptoparser/default.nix b/pkgs/development/python-modules/cryptoparser/default.nix
index 11425b4022ed..ad87757592ee 100644
--- a/pkgs/development/python-modules/cryptoparser/default.nix
+++ b/pkgs/development/python-modules/cryptoparser/default.nix
@@ -24,6 +24,11 @@ buildPythonPackage rec {
     hash = "sha256-bEvhMVcm9sXlfhxUD2K4N10nusgxpGYFJQLtJE1/qok=";
   };
 
+  patches = [
+    # https://gitlab.com/coroner/cryptoparser/-/merge_requests/2
+    ./fix-dirs-exclude.patch
+  ];
+
   build-system = [
     setuptools
     setuptools-scm
diff --git a/pkgs/development/python-modules/cryptoparser/fix-dirs-exclude.patch b/pkgs/development/python-modules/cryptoparser/fix-dirs-exclude.patch
new file mode 100644
index 000000000000..c667b3b1a8e5
--- /dev/null
+++ b/pkgs/development/python-modules/cryptoparser/fix-dirs-exclude.patch
@@ -0,0 +1,27 @@
+From 512b5d6e30784594db46bcd0071d63da7065e478 Mon Sep 17 00:00:00 2001
+From: Ivan Mincik <ivan.mincik@gmail.com>
+Date: Wed, 17 Sep 2025 14:09:31 +0200
+Subject: [PATCH] Fix directories exclude from package
+
+* correctly exclude submodules directory
+* also exclude docs directory
+---
+ pyproject.toml | 2 +-
+ 1 file changed, 1 insertion(+), 1 deletion(-)
+
+diff --git a/pyproject.toml b/pyproject.toml
+index 73897d6..74d43e4 100644
+--- a/pyproject.toml
++++ b/pyproject.toml
+@@ -75,7 +75,7 @@ technical_name = 'cryptoparser'
+ license-files = ['LICENSE.txt']
+ 
+ [tool.setuptools.packages.find]
+-exclude = ['submodules']
++exclude = ['submodules*', 'docs']
+ 
+ [tool.tox]
+ envlist = [
+-- 
+GitLab
+
