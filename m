From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/14] fetchFromGitHub: pass tag to mkDerivation uniformly
Date: Wed, 29 Oct 2025 15:30:54 +0000
Message-ID: <456751.patch.3754cf57cf22@nixpkgs.nixlore.dev>
In-Reply-To: <456751@nixpkgs.nixlore.dev>
References: <456751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456751/commits/3754cf57cf224d5d6d4ac753cba052fe23451e34
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/fetchgithub/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/build-support/fetchgithub/default.nix b/pkgs/build-support/fetchgithub/default.nix
index 481de15afa91..ea40c6adbd55 100644
--- a/pkgs/build-support/fetchgithub/default.nix
+++ b/pkgs/build-support/fetchgithub/default.nix
@@ -159,6 +159,7 @@ lib.makeOverridable (
               inherit
                 owner
                 repo
+                tag
                 ;
             };
             passthru = {
@@ -176,7 +177,6 @@ lib.makeOverridable (
 
   fetcher fetcherArgs
   // {
-    inherit owner repo tag;
     rev = revWithTag;
   }
 )
