From: "Thane Gill" <me@thanegill.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python314Packages.yalexs: drop stale aiounittest test input
Date: Sat, 13 Jun 2026 03:31:41 +0000
Message-ID: <531223.patch.5398b79f3939@nixpkgs.nixlore.dev>
In-Reply-To: <531223@nixpkgs.nixlore.dev>
References: <531223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531223/commits/5398b79f3939d8a84412f3e72d9b74df0ea07650
X-GitHub-Login: thanegill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

yalexs 9.2.7 no longer uses aiounittest in its test suite, but it remained in nativeCheckInputs. aiounittest is unsupported on Python 3.14, so the dead dependency broke the build (and the august/yale/yale_home Home Assistant components). Remove it.
---
 pkgs/development/python-modules/yalexs/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/python-modules/yalexs/default.nix b/pkgs/development/python-modules/yalexs/default.nix
index 4945caa07cf7..a429afaae31e 100644
--- a/pkgs/development/python-modules/yalexs/default.nix
+++ b/pkgs/development/python-modules/yalexs/default.nix
@@ -3,7 +3,6 @@
   aiofiles,
   aiohttp,
   aioresponses,
-  aiounittest,
   buildPythonPackage,
   ciso8601,
   fetchFromGitHub,
@@ -54,7 +53,6 @@ buildPythonPackage rec {
 
   nativeCheckInputs = [
     aioresponses
-    aiounittest
     pytest-asyncio
     pytest-cov-stub
     pytest-freezegun
