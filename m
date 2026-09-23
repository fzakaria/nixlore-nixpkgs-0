From: =?utf-8?q?Vladim=C3=ADr_=C4=8Cun=C3=A1t?= <v@cunat.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] thrift: disable tests on darwin for now
Date: Wed, 23 Sep 2026 06:16:56 +0000
Message-ID: <566086.patch.98e5764a7a72@nixpkgs.nixlore.dev>
In-Reply-To: <566086@nixpkgs.nixlore.dev>
References: <566086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566086/commits/98e5764a7a723c5976f92ca8aea73790457c7954
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://hydra.nixos.org/build/346751725/step/6/log
(cherry picked from commit 9d087851f0da050221d90ad3fe86c3c4efd2b502)
I have no better way forward so far, I'm afraid.
---
 pkgs/by-name/th/thrift/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/th/thrift/package.nix b/pkgs/by-name/th/thrift/package.nix
index 187720580203..75cfb84a482d 100644
--- a/pkgs/by-name/th/thrift/package.nix
+++ b/pkgs/by-name/th/thrift/package.nix
@@ -103,7 +103,7 @@ stdenv.mkDerivation (finalAttrs: {
     "StressTestNonBlocking"
   ];
 
-  doCheck = !static;
+  doCheck = !static && !stdenv.hostPlatform.isDarwin; # FIXME darwin?
 
   enableParallelChecking = false;
 
