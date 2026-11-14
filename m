From: =?utf-8?q?Philippe_H=C3=BCrlimann?= <p@hurlimann.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.setuptools: 83.0.0 -> 84.2.1
Date: Sat, 14 Nov 2026 11:39:03 +0000
Message-ID: <588095.patch.9aa45cbd2a7d@nixpkgs.nixlore.dev>
In-Reply-To: <588095@nixpkgs.nixlore.dev>
References: <588095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588095/commits/9aa45cbd2a7d004d9fc849c5cfe1fd1adff4cbf5
X-GitHub-Login: p-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/setuptools/default.nix        | 4 ++--
 .../python-modules/setuptools/reproducible-wheel.patch        | 2 +-
 2 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/setuptools/default.nix b/pkgs/development/python-modules/setuptools/default.nix
index dd8625117916..f40fe8850f6c 100644
--- a/pkgs/development/python-modules/setuptools/default.nix
+++ b/pkgs/development/python-modules/setuptools/default.nix
@@ -9,14 +9,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "setuptools";
-  version = "83.0.0";
+  version = "84.2.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "pypa";
     repo = "setuptools";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Gn2gH2LnsgeX1MvDRBbnFnI6WjkjBFItU4SelowkjBc=";
+    hash = "sha256-obgIUthGkB2A3DrxtiQDh2wf2BStaDtPdqOPIX52P+c=";
   };
 
   patches = [
diff --git a/pkgs/development/python-modules/setuptools/reproducible-wheel.patch b/pkgs/development/python-modules/setuptools/reproducible-wheel.patch
index 8b2e1881d089..e0b6a279b5fb 100644
--- a/pkgs/development/python-modules/setuptools/reproducible-wheel.patch
+++ b/pkgs/development/python-modules/setuptools/reproducible-wheel.patch
@@ -6,7 +6,7 @@ diff --git a/setuptools/version.py b/setuptools/version.py
 -
 -try:
 -    __version__ = metadata.version('setuptools') or '0.dev0+unknown'
--except Exception:
+-except Exception:  # noqa: BLE001 # intentional broad fallback
 -    __version__ = '0.dev0+unknown'
 +# Hardcoded for reproducible builds
 +# This avoids runtime metadata queries that can vary between builds
