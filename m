From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 059/100] python3Packages.nix-prefetch-github: move env variable(s) into env for structuredAttrs
Date: Thu, 19 Feb 2026 17:09:07 +0000
Message-ID: <492178.patch.244e41091f2c@nixpkgs.nixlore.dev>
In-Reply-To: <492178@nixpkgs.nixlore.dev>
References: <492178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492178/commits/244e41091f2c886b3d256efb4e2336ed6f4e7c3b
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/nix-prefetch-github/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/nix-prefetch-github/default.nix b/pkgs/development/python-modules/nix-prefetch-github/default.nix
index ae1d3c35eac2..d4aed2d8de0d 100644
--- a/pkgs/development/python-modules/nix-prefetch-github/default.nix
+++ b/pkgs/development/python-modules/nix-prefetch-github/default.nix
@@ -47,7 +47,7 @@ buildPythonPackage rec {
   sphinxRoot = "docs";
 
   # ignore tests which are impure
-  DISABLED_TESTS = "network requires_nix_build";
+  env.DISABLED_TESTS = "network requires_nix_build";
 
   meta = {
     description = "Prefetch sources from github";
