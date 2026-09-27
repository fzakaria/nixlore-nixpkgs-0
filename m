From: "Eric Berquist" <eric.berquist@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.mygpoclient: reenable Darwin tests
Date: Sun, 27 Sep 2026 02:55:42 +0000
Message-ID: <567320.patch.4fff559589aa@nixpkgs.nixlore.dev>
In-Reply-To: <567320@nixpkgs.nixlore.dev>
References: <567320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567320/commits/4fff559589aa94b72a935c4cbf95b7bfd5a6c88f
X-GitHub-Login: berquist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mygpoclient/default.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/development/python-modules/mygpoclient/default.nix b/pkgs/development/python-modules/mygpoclient/default.nix
index c733972339a4..de72a96366c0 100644
--- a/pkgs/development/python-modules/mygpoclient/default.nix
+++ b/pkgs/development/python-modules/mygpoclient/default.nix
@@ -37,10 +37,6 @@ buildPythonPackage (finalAttrs: {
     pytestCheckHook
   ];
 
-  disabledTestPaths = lib.optionals (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isx86_64) [
-    "mygpoclient/http_test.py"
-  ];
-
   __darwinAllowLocalNetworking = true;
 
   meta = {
