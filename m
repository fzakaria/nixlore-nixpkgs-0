From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] addchain: use finalAttrs
Date: Wed, 25 Nov 2026 19:37:01 +0000
Message-ID: <593248.patch.84c74af39d4f@nixpkgs.nixlore.dev>
In-Reply-To: <593248@nixpkgs.nixlore.dev>
References: <593248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593248/commits/84c74af39d4f60d95e86013ad2153949aaa7f549
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ad/addchain/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ad/addchain/package.nix b/pkgs/by-name/ad/addchain/package.nix
index 03a03ebe70f2..cc31356d4a9f 100644
--- a/pkgs/by-name/ad/addchain/package.nix
+++ b/pkgs/by-name/ad/addchain/package.nix
@@ -4,14 +4,14 @@
   fetchFromGitHub,
   nix-update-script,
 }:
-buildGoModule rec {
+buildGoModule (finalAttrs: {
   pname = "addchain";
   version = "0.4.0";
 
   src = fetchFromGitHub {
     owner = "mmcloughlin";
     repo = "addchain";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     fetchSubmodules = false;
     hash = "sha256-msuZgNYqN1QldrbXJJ4BFXYhUsllAPt8W0KRrr8p6TM=";
   };
@@ -21,7 +21,7 @@ buildGoModule rec {
   ldflags = [
     "-s"
     "-w"
-    "-X github.com/mmcloughlin/addchain/meta.buildversion=${version}"
+    "-X github.com/mmcloughlin/addchain/meta.buildversion=${finalAttrs.version}"
   ];
 
   passthru = {
@@ -41,4 +41,4 @@ buildGoModule rec {
     ];
     mainProgram = "addchain";
   };
-}
+})
