From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.aiohttp: only depend on async-timeout for Python < 3.11
Date: Mon, 20 Oct 2025 01:45:23 +0000
Message-ID: <453680.patch.7617aa5f1154@nixpkgs.nixlore.dev>
In-Reply-To: <453680@nixpkgs.nixlore.dev>
References: <453680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453680/commits/7617aa5f11549d0b7c0c33b5d034d08760e90159
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/aiohttp/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/aiohttp/default.nix b/pkgs/development/python-modules/aiohttp/default.nix
index 7a7163164594..010a997cd972 100644
--- a/pkgs/development/python-modules/aiohttp/default.nix
+++ b/pkgs/development/python-modules/aiohttp/default.nix
@@ -94,15 +94,18 @@ buildPythonPackage rec {
   dependencies = [
     aiohappyeyeballs
     aiosignal
-    async-timeout
     attrs
     frozenlist
     multidict
     propcache
     yarl
   ]
+  ++ lib.optionals (pythonOlder "3.11") [
+    async-timeout
+  ]
   ++ optional-dependencies.speedups;
 
+
   optional-dependencies.speedups = [
     aiodns
     (if isPyPy then brotlicffi else brotli)
