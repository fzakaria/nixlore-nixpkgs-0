From: "liberodark" <liberodark@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stash: add riscv64-linux support
Date: Sun, 11 Oct 2026 14:19:45 +0000
Message-ID: <572830.patch.624c28e65b81@nixpkgs.nixlore.dev>
In-Reply-To: <572830@nixpkgs.nixlore.dev>
References: <572830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572830/commits/624c28e65b81408faf1067e94674500b8bfd5620
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/stash/package.nix | 6 +-----
 1 file changed, 1 insertion(+), 5 deletions(-)

diff --git a/pkgs/by-name/st/stash/package.nix b/pkgs/by-name/st/stash/package.nix
index 1157c9ecbfa6..81b9971bb68d 100644
--- a/pkgs/by-name/st/stash/package.nix
+++ b/pkgs/by-name/st/stash/package.nix
@@ -133,11 +133,7 @@ buildGoModule (
       maintainers = with lib.maintainers; [
         DrakeTDL
       ];
-      platforms = [
-        "x86_64-linux"
-        "aarch64-linux"
-        "aarch64-darwin"
-      ];
+      platforms = lib.platforms.linux ++ lib.platforms.darwin;
     };
   }
 )
