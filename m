From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.okonomiyaki: drop stale substituteInPlace, unbreak darwin
Date: Fri, 12 Sep 2025 09:46:53 +0000
Message-ID: <442319.patch.dbd51bb6990f@nixpkgs.nixlore.dev>
In-Reply-To: <442319@nixpkgs.nixlore.dev>
References: <442319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442319/commits/dbd51bb6990fdff70b8c73f4df09de129805d199
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

co-authored-by: Devin Singh <drsingh2518@icloud.com>
---
 pkgs/development/python-modules/okonomiyaki/default.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/development/python-modules/okonomiyaki/default.nix b/pkgs/development/python-modules/okonomiyaki/default.nix
index d5365439945c..5ee380a8c820 100644
--- a/pkgs/development/python-modules/okonomiyaki/default.nix
+++ b/pkgs/development/python-modules/okonomiyaki/default.nix
@@ -64,10 +64,6 @@ buildPythonPackage rec {
       --replace-fail 'runtime_info = PythonRuntime.from_running_python()' 'raise unittest.SkipTest() #'
     substituteInPlace okonomiyaki/platforms/_platform.py \
       --replace-fail 'name.split()[0]' '(name.split() or [""])[0]'
-  ''
-  + lib.optionalString stdenv.hostPlatform.isDarwin ''
-    substituteInPlace okonomiyaki/platforms/tests/test_pep425.py \
-      --replace-fail 'self.assertEqual(platform_tag, self.tag.platform)' 'raise unittest.SkipTest()'
   '';
 
   pythonImportsCheck = [ "okonomiyaki" ];
