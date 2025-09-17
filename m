From: "Ivan Mincik" <ivan.mincik@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.cryptolyzer: fix directories exclude from python package
Date: Wed, 17 Sep 2025 13:01:12 +0000
Message-ID: <443734.patch.8baabeae4aac@nixpkgs.nixlore.dev>
In-Reply-To: <443734@nixpkgs.nixlore.dev>
References: <443734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443734/commits/8baabeae4aac4c2ecadbd71cf537e8393fc229af
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* correctly exclude submodules directory
* also exclude docs directory
---
 .../python-modules/cryptolyzer/default.nix    |  5 ++++
 .../cryptolyzer/fix-dirs-exclude.patch        | 27 +++++++++++++++++++
 2 files changed, 32 insertions(+)
 create mode 100644 pkgs/development/python-modules/cryptolyzer/fix-dirs-exclude.patch

diff --git a/pkgs/development/python-modules/cryptolyzer/default.nix b/pkgs/development/python-modules/cryptolyzer/default.nix
index f9ae2daca9a8..917990075ff0 100644
--- a/pkgs/development/python-modules/cryptolyzer/default.nix
+++ b/pkgs/development/python-modules/cryptolyzer/default.nix
@@ -30,6 +30,11 @@ buildPythonPackage rec {
     hash = "sha256-rRiRaXONLMNirKsK+QZWMSvaGeSLrHN9BpM8dhxoaxY=";
   };
 
+  patches = [
+    # https://gitlab.com/coroner/cryptolyzer/-/merge_requests/4
+    ./fix-dirs-exclude.patch
+  ];
+
   pythonRemoveDeps = [ "bs4" ];
 
   build-system = [
diff --git a/pkgs/development/python-modules/cryptolyzer/fix-dirs-exclude.patch b/pkgs/development/python-modules/cryptolyzer/fix-dirs-exclude.patch
new file mode 100644
index 000000000000..0455c892b993
--- /dev/null
+++ b/pkgs/development/python-modules/cryptolyzer/fix-dirs-exclude.patch
@@ -0,0 +1,27 @@
+From 5ba89bc0bcc23fc7e8cd3eefb2d78b5a63f4fc66 Mon Sep 17 00:00:00 2001
+From: Ivan Mincik <ivan.mincik@gmail.com>
+Date: Wed, 17 Sep 2025 14:44:15 +0200
+Subject: [PATCH] Fix directories exclude from package
+
+* correctly exclude submodules directory
+* also exclude docs directory
+---
+ pyproject.toml | 2 +-
+ 1 file changed, 1 insertion(+), 1 deletion(-)
+
+diff --git a/pyproject.toml b/pyproject.toml
+index 96a0fa89..a26ee257 100644
+--- a/pyproject.toml
++++ b/pyproject.toml
+@@ -106,7 +106,7 @@ technical_name = 'cryptolyzer'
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
