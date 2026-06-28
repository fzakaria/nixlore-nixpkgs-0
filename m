From: "Ivan Petkov" <ivanppetkov@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pv: set nixosTests.sanoid as part of passthru.tests
Date: Sun, 28 Jun 2026 01:17:49 +0000
Message-ID: <536167.patch.0874f3bc450d@nixpkgs.nixlore.dev>
In-Reply-To: <536167@nixpkgs.nixlore.dev>
References: <536167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536167/commits/0874f3bc450dab7a84c656fd2c1c998f18835987
X-GitHub-Login: ipetkov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The recent bump from 1.10.5 to 1.11.0 broke syncoid (and its tests) so
this will avoid future breakage in the absence of pv-specific tests
---
 pkgs/by-name/pv/pv/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/pv/pv/package.nix b/pkgs/by-name/pv/pv/package.nix
index 621925dcb881..1e89613cf82e 100644
--- a/pkgs/by-name/pv/pv/package.nix
+++ b/pkgs/by-name/pv/pv/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchurl,
+  nixosTests,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -13,6 +14,9 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-/ALJ/CuCsgqSzI2Y+ES+Y/IqvZh1Go5KvIdeHYA2Yus=";
   };
 
+  # pv is used by syncoid (part of the sanoid package) by default
+  passthru.tests = nixosTests.sanoid;
+
   meta = {
     homepage = "https://www.ivarch.com/programs/pv.shtml";
     description = "Tool for monitoring the progress of data through a pipeline";
