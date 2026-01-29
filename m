From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python314Packages.throttler: migrate to finalAttrs
Date: Thu, 29 Jan 2026 23:51:02 +0000
Message-ID: <485175.patch.4f1c2451e20e@nixpkgs.nixlore.dev>
In-Reply-To: <485175@nixpkgs.nixlore.dev>
References: <485175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485175/commits/4f1c2451e20ec69c029125f224e30021b629d165
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/throttler/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/throttler/default.nix b/pkgs/development/python-modules/throttler/default.nix
index 4f5f501a2da2..6908fff18ed8 100644
--- a/pkgs/development/python-modules/throttler/default.nix
+++ b/pkgs/development/python-modules/throttler/default.nix
@@ -7,7 +7,7 @@
   setuptools,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "throttler";
   version = "1.2.3";
   pyproject = true;
@@ -15,7 +15,7 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "uburuntu";
     repo = "throttler";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-zcKhHA1PDEpfp+I/zHaGeg1x1F2LM0m7GxMLGDscCsw=";
   };
 
@@ -34,10 +34,10 @@ buildPythonPackage rec {
   ];
 
   meta = {
-    changelog = "https://github.com/uburuntu/throttler/releases/tag/${src.tag}";
+    changelog = "https://github.com/uburuntu/throttler/releases/tag/${finalAttrs.src.tag}";
     description = "Zero-dependency Python package for easy throttling with asyncio support";
     homepage = "https://github.com/uburuntu/throttler";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ renatoGarcia ];
   };
-}
+})
