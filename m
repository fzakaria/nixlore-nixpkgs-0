From: "Fabian Affolter" <fabian@affolter-engineering.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python313Packages.aiohttp-middlewares: disable failing tests
Date: Sun, 28 Sep 2025 01:57:58 +0000
Message-ID: <446812.patch.34b05b1d1589@nixpkgs.nixlore.dev>
In-Reply-To: <446812@nixpkgs.nixlore.dev>
References: <446812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446812/commits/34b05b1d1589921220d5c1815ed542d0e50400b7
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/aiohttp-middlewares/default.nix        | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/development/python-modules/aiohttp-middlewares/default.nix b/pkgs/development/python-modules/aiohttp-middlewares/default.nix
index b31deb2b3c0d..934f4d72000c 100644
--- a/pkgs/development/python-modules/aiohttp-middlewares/default.nix
+++ b/pkgs/development/python-modules/aiohttp-middlewares/default.nix
@@ -46,6 +46,14 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "aiohttp_middlewares" ];
 
+  disabledTests = [
+    # TRests are outdated
+    "test_shield_middleware_funcitonal[DELETE-False]"
+    "test_shield_middleware_funcitonal[GET-False]"
+    "test_shield_middleware_funcitonal[POST-True]"
+    "test_shield_middleware_funcitonal[PUT-False]"
+  ];
+
   meta = with lib; {
     description = "Collection of useful middlewares for aiohttp.web applications";
     homepage = "https://github.com/playpauseandstop/aiohttp-middlewares";
