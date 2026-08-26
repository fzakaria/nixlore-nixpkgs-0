From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_2/2]_rocqPackages.relation-algebra:_1.8.1_=E2=86=92_1.9.?= =?utf-8?q?0?=
Date: Wed, 26 Aug 2026 14:31:27 +0000
Message-ID: <556748.patch.70f741d7722c@nixpkgs.nixlore.dev>
In-Reply-To: <556748@nixpkgs.nixlore.dev>
References: <556748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556748/commits/70f741d7722cf796d749ce8fec91f97aaa31c5af
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/rocq-modules/relation-algebra/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/rocq-modules/relation-algebra/default.nix b/pkgs/development/rocq-modules/relation-algebra/default.nix
index 4957a83a0905..0d6fb9c22ebd 100644
--- a/pkgs/development/rocq-modules/relation-algebra/default.nix
+++ b/pkgs/development/rocq-modules/relation-algebra/default.nix
@@ -19,6 +19,7 @@ mkRocqDerivation {
     in
     with lib.versions;
     lib.switch rocq-core.rocq-version [
+      (case (isEq "9.2") "1.9.0")
       (case (range "9.0" "9.2") "1.8.1")
       (case (isEq "8.20") "1.7.11")
       (case (range "8.18" "8.19") "1.7.10")
@@ -35,6 +36,7 @@ mkRocqDerivation {
 
   releaseRev = v: if lib.versions.range "1.7.6" "1.7.9" v then "v.${v}" else "v${v}";
 
+  release."1.9.0".hash = "sha256-VxeyxOhvyZzvJss93IFsoU/k6QinpepFUdIf8PG4V9A=";
   release."1.8.1".hash = "sha256-pVeoPt8z1StOfFu5ALCAAxKHecxVNTn9dBXt+nL5d2s=";
   release."1.8.0".hash = "sha256-RnY+a57KnStACteaT5dKQoCCH0qp7/W+4qoaApIilj0=";
   release."1.7.11".hash = "sha256-ZOV0lUdduSabW9Qsz70clkO7QK/NK2STaHqBWcXb7nI=";
