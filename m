From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.aiohttp: remove blockbuster as it is only required for benchmark tests which we do not run
Date: Mon, 12 Oct 2026 20:37:51 +0000
Message-ID: <573356.patch.994f2b3db0a5@nixpkgs.nixlore.dev>
In-Reply-To: <573356@nixpkgs.nixlore.dev>
References: <573356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573356/commits/994f2b3db0a5a00370a8967c7e2e98d760062e11
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream has code to check if blockbuster exists and skips benchmark
tests if it does not, which is exactly what we want.
This reduces the rebuild count for blockbuster hopefully down to be
mergeable to master.
I verified this by running the tests before and after and all the counts
stayed the same.
---
 pkgs/development/python-modules/aiohttp/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/python-modules/aiohttp/default.nix b/pkgs/development/python-modules/aiohttp/default.nix
index d94a6bd4688c..13ea96050f3a 100644
--- a/pkgs/development/python-modules/aiohttp/default.nix
+++ b/pkgs/development/python-modules/aiohttp/default.nix
@@ -108,7 +108,6 @@ buildPythonPackage (finalAttrs: {
   ];
 
   nativeCheckInputs = [
-    blockbuster
     freezegun
     gunicorn
     isal
