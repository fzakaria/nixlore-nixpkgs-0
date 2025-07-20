From: "Pascal Jungblut" <mail@pascalj.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] distcc: Add aarch64-darwin as a platform
Date: Sun, 20 Jul 2025 15:17:18 +0000
Message-ID: <426957.patch.5b621c249e32@nixpkgs.nixlore.dev>
In-Reply-To: <426957@nixpkgs.nixlore.dev>
References: <426957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426957/commits/5b621c249e32f4f4bd0aef7e9b7c33a3029f5a43
X-GitHub-Login: pascalj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The platform was removed in 431141c, but it builds fine on current
aarch64-darwin systems.
---
 pkgs/development/tools/misc/distcc/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/misc/distcc/default.nix b/pkgs/development/tools/misc/distcc/default.nix
index cc5a704dcef0..4e0df97cb35b 100644
--- a/pkgs/development/tools/misc/distcc/default.nix
+++ b/pkgs/development/tools/misc/distcc/default.nix
@@ -102,8 +102,8 @@ let
       homepage = "http://distcc.org";
       license = "GPL";
 
-      platforms = lib.platforms.linux;
-      maintainers = with lib.maintainers; [ anderspapitto ];
+      platforms = lib.platforms.linux ++ lib.platforms.darwin;
+      maintainers = with lib.maintainers; [ pascalj ];
     };
   };
 in
