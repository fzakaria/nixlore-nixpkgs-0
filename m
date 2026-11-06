From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 028/100] python3Packages.aiovodafone: 3.3.5 -> 3.3.11
Date: Fri, 06 Nov 2026 01:23:57 +0000
Message-ID: <583840.patch.0a3cc9656fab@nixpkgs.nixlore.dev>
In-Reply-To: <583840@nixpkgs.nixlore.dev>
References: <583840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583840/commits/0a3cc9656fabf857b6e8deb845054c446a69108a
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/chemelli74/aiovodafone/blob/v3.3.11/CHANGELOG.md
---
 .../python-modules/aiovodafone/default.nix         | 14 ++++++++++----
 1 file changed, 10 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/aiovodafone/default.nix b/pkgs/development/python-modules/aiovodafone/default.nix
index ebe42949d39e..28a3511be545 100644
--- a/pkgs/development/python-modules/aiovodafone/default.nix
+++ b/pkgs/development/python-modules/aiovodafone/default.nix
@@ -3,7 +3,6 @@
   aiohttp,
   beautifulsoup4,
   buildPythonPackage,
-  cryptography,
   fetchFromGitHub,
   orjson,
   pycryptodome,
@@ -15,22 +14,29 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "aiovodafone";
-  version = "3.3.5";
+  version = "3.3.11";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "chemelli74";
     repo = "aiovodafone";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-AOE4fM+RH3Ls7p2QPdLLq78b5hnxvmqBfib8u/gykfA=";
+    hash = "sha256-k8DaYuff0rZYVLppVagPphUu/WCoza0IOSp+uoD5oCI=";
   };
 
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail "setuptools>=84.2.1" "setuptools"
+  '';
+
+  # all deps are needlessly pinned to very recent versions
+  pythonRelaxDeps = true;
+
   build-system = [ setuptools ];
 
   dependencies = [
     aiohttp
     beautifulsoup4
-    cryptography
     orjson
     pycryptodome
     segno
