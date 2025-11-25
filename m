From: "David McFarland" <corngood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cygwin.w32api: limit platforms to cygwin
Date: Tue, 25 Nov 2025 16:09:01 +0000
Message-ID: <464974.patch.9dd0669e491e@nixpkgs.nixlore.dev>
In-Reply-To: <464974@nixpkgs.nixlore.dev>
References: <464974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464974/commits/9dd0669e491ee8ce9064ab94a8301b189eabf075
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is currently failing on linux, and isn't needed outside of Cygwin
at the moment.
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
