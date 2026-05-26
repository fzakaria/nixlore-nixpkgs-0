From: "Boris Nagaev" <bnagaev@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vcmi: fix build (broken hash)
Date: Tue, 26 May 2026 03:56:03 +0000
Message-ID: <524297.patch.78e157309ea3@nixpkgs.nixlore.dev>
In-Reply-To: <524297@nixpkgs.nixlore.dev>
References: <524297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524297/commits/78e157309ea3f035ee738035be3b501d5c42b0c6
X-GitHub-Login: starius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is mysterious, since upstream says they did not moved the tag:
https://github.com/vcmi/vcmi/issues/7382

It is not clear what happened. Maybe a wrong version was cached in
ryantm build machine? Without that old
/nix/store/04ixyx6agsfbgf99ag5mf01fxm1hv4gb-source, we cannot prove
what it contained.
---
 pkgs/by-name/vc/vcmi/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/vc/vcmi/package.nix b/pkgs/by-name/vc/vcmi/package.nix
index ef2c940b8c1d..dcf8d5421ca3 100644
--- a/pkgs/by-name/vc/vcmi/package.nix
+++ b/pkgs/by-name/vc/vcmi/package.nix
@@ -35,7 +35,7 @@ stdenv.mkDerivation (finalAttrs: {
     repo = "vcmi";
     tag = finalAttrs.version;
     fetchSubmodules = true;
-    hash = "sha256-uzdnRKF0xb2B2r6kTzk6OEDGBdOwcu9eGYsvv4ALCF0=";
+    hash = "sha256-iV1twkoOJyUsUkq17mdTYk1YvfmUtLHdtR3H77BoNJk=";
   };
 
   nativeBuildInputs = [
