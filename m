From: "Marius Kleidl" <1375043+Acconut@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tusd: 2.9.2 -> 2.10.4
Date: Tue, 08 Dec 2026 20:55:15 +0000
Message-ID: <599567.patch.9288af2e6ec9@nixpkgs.nixlore.dev>
In-Reply-To: <599567@nixpkgs.nixlore.dev>
References: <599567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599567/commits/9288af2e6ec91d427f7f3d531fa75eb0b9e9210e
X-GitHub-Login: Acconut
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Manual backport of #595816 to release-26.05. Fixes CVE-2026-144622 /
GHSA-xgf2-wxx4-3r42 (and GHSA-4jc4-7xx3-gfcv), fixed upstream in 2.10.3+.

Not-cherry-picked-because: release-26.05 still had tusd 2.9.2, so cherry-picking 7ffb8d0489056903a4f239aff847af76e6745585 (2.10.2 -> 2.10.4) failed; applied the same package update as on master instead.

Assisted-by: Cursor
---
 pkgs/by-name/tu/tusd/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/tu/tusd/package.nix b/pkgs/by-name/tu/tusd/package.nix
index f85925edcc68..3dac84fcb29f 100644
--- a/pkgs/by-name/tu/tusd/package.nix
+++ b/pkgs/by-name/tu/tusd/package.nix
@@ -7,16 +7,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "tusd";
-  version = "2.9.2";
+  version = "2.10.4";
 
   src = fetchFromGitHub {
     owner = "tus";
     repo = "tusd";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-bHC1pUx/GW3IWtGqsGOOBMWTRM65oCKg9gTL5L8GT+0=";
+    hash = "sha256-5CoxvgzKKYz7T6fq5ShgzSd0gFliBKfRuLwHtHCc09M=";
   };
 
-  vendorHash = "sha256-sNWB/qiF/DhRpF0Z+m1NQ3ydUWAr9NdsSaRx0BT8C98=";
+  vendorHash = "sha256-scXn13VXDWQPPAzEPnF6l/xPOA4Rz1Wc9+zxkVfMgqM=";
 
   ldflags = [
     "-X github.com/tus/tusd/v2/cmd/tusd/cli.VersionName=v${finalAttrs.version}"
