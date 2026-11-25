From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.acme: use finalAttrs
Date: Wed, 25 Nov 2026 14:46:27 +0000
Message-ID: <593108.patch.c816c9f42a7e@nixpkgs.nixlore.dev>
In-Reply-To: <593108@nixpkgs.nixlore.dev>
References: <593108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593108/commits/c816c9f42a7ef43e2e2d75d5f7f47b9e952baf64
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/acme/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/acme/default.nix b/pkgs/development/python-modules/acme/default.nix
index cf693f17b4d9..2263f83dd79e 100644
--- a/pkgs/development/python-modules/acme/default.nix
+++ b/pkgs/development/python-modules/acme/default.nix
@@ -9,12 +9,12 @@
   setuptools,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "acme";
   inherit (certbot) version src;
   pyproject = true;
 
-  sourceRoot = "${src.name}/acme";
+  sourceRoot = "${finalAttrs.src.name}/acme";
 
   build-system = [
     setuptools
@@ -36,4 +36,4 @@ buildPythonPackage rec {
   meta = certbot.meta // {
     description = "ACME protocol implementation in Python";
   };
-}
+})
