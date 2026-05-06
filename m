From: "shutdaun" <rostics@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/11] tcprelay: apply review fixes
Date: Wed, 06 May 2026 19:36:42 +0000
Message-ID: <517418.patch.82ab76fbc682@nixpkgs.nixlore.dev>
In-Reply-To: <517418@nixpkgs.nixlore.dev>
References: <517418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517418/commits/82ab76fbc6828dd6788582370ecaec436e731d30
X-GitHub-Login: shutdaun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tc/tcprelay/package.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/tc/tcprelay/package.nix b/pkgs/by-name/tc/tcprelay/package.nix
index dda21ee60d45..0303c7b11eb9 100644
--- a/pkgs/by-name/tc/tcprelay/package.nix
+++ b/pkgs/by-name/tc/tcprelay/package.nix
@@ -2,10 +2,9 @@
   lib,
   buildGoModule,
   fetchFromGitLab,
-  finalAttrs ? { },
 }:
 
-buildGoModule {
+buildGoModule (finalAttrs: {
   pname = "tcprelay";
   version = "0.1.0";
 
@@ -28,4 +27,4 @@ buildGoModule {
     mainProgram = "tcprelay";
     platforms = platforms.all;
   };
-}
+})
