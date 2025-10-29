From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/14] fetchFromGitHub: pass meta via fetcherArgs
Date: Wed, 29 Oct 2025 15:30:52 +0000
Message-ID: <456751.patch.e0ba367c2bfc@nixpkgs.nixlore.dev>
In-Reply-To: <456751@nixpkgs.nixlore.dev>
References: <456751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456751/commits/e0ba367c2bfc078426b746ec0c3d8275b7b40f68
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/fetchgithub/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/build-support/fetchgithub/default.nix b/pkgs/build-support/fetchgithub/default.nix
index c25c86e6f772..e25ee6bc53ed 100644
--- a/pkgs/build-support/fetchgithub/default.nix
+++ b/pkgs/build-support/fetchgithub/default.nix
@@ -158,12 +158,12 @@ lib.makeOverridable (
       // privateAttrs
       // {
         inherit name;
+        meta = newMeta;
       };
   in
 
   fetcher fetcherArgs
   // {
-    meta = newMeta;
     inherit owner repo tag;
     rev = revWithTag;
   }
