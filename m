From: "David McFarland" <corngood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cygwin.w32api: limit platforms to cygwin
Date: Wed, 26 Nov 2025 13:58:51 +0000
Message-ID: <465270.patch.6fefac5a6bd6@nixpkgs.nixlore.dev>
In-Reply-To: <465270@nixpkgs.nixlore.dev>
References: <465270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465270/commits/6fefac5a6bd682646e3824346141a14ee92f7050
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is currently failing on linux, and isn't needed outside of Cygwin
at the moment.

(cherry picked from commit 9dd0669e491ee8ce9064ab94a8301b189eabf075)
---
 pkgs/os-specific/cygwin/w32api/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/os-specific/cygwin/w32api/default.nix b/pkgs/os-specific/cygwin/w32api/default.nix
index 1fcb6d607066..bee269007663 100644
--- a/pkgs/os-specific/cygwin/w32api/default.nix
+++ b/pkgs/os-specific/cygwin/w32api/default.nix
@@ -38,7 +38,7 @@
         downloadPage
         license
         ;
-      platforms = lib.platforms.unix ++ lib.platforms.windows;
+      platforms = lib.platforms.cygwin;
       maintainers = [ lib.maintainers.corngood ];
     };
   }
