From: "SandaruKasa" <sandarukasa@ya.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.aiohttp: writableTmpDirAsHomeHook
Date: Fri, 10 Jul 2026 20:59:53 +0000
Message-ID: <540502.patch.0e998d4f97f9@nixpkgs.nixlore.dev>
In-Reply-To: <540502@nixpkgs.nixlore.dev>
References: <540502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540502/commits/0e998d4f97f9d857e43c0a710d906591f059a909
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/aiohttp/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/aiohttp/default.nix b/pkgs/development/python-modules/aiohttp/default.nix
index 15ef808fcecf..0302f0d6ac43 100644
--- a/pkgs/development/python-modules/aiohttp/default.nix
+++ b/pkgs/development/python-modules/aiohttp/default.nix
@@ -5,6 +5,7 @@
   fetchFromGitHub,
   isPyPy,
   pythonOlder,
+  writableTmpDirAsHomeHook,
 
   # build-system
   cython,
@@ -103,6 +104,8 @@ buildPythonPackage rec {
   ];
 
   nativeCheckInputs = [
+    writableTmpDirAsHomeHook
+
     blockbuster
     freezegun
     gunicorn
@@ -150,8 +153,6 @@ buildPythonPackage rec {
     # aiohttp in current folder shadows installed version
     rm -r aiohttp
     touch tests/data.unknown_mime_type # has to be modified after 1 Jan 1990
-
-    export HOME=$(mktemp -d)
   ''
   + lib.optionalString stdenv.hostPlatform.isDarwin ''
     # Work around "OSError: AF_UNIX path too long"
