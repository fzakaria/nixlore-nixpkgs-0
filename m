From: "Dan Xin" <davinci42.cn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] luaPackages.luxio: restrict meta.platforms to linux
Date: Fri, 04 Dec 2026 06:36:08 +0000
Message-ID: <597362.patch.16e37691dfc9@nixpkgs.nixlore.dev>
In-Reply-To: <597362@nixpkgs.nixlore.dev>
References: <597362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597362/commits/16e37691dfc9e13cd5d92919333e7d18ee0f0217
X-GitHub-Login: DaVinci42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Crush:copilot/gemini-4-neon
---
 pkgs/top-level/lua-packages.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/top-level/lua-packages.nix b/pkgs/top-level/lua-packages.nix
index 077a3ec34968..2927d2151cdf 100644
--- a/pkgs/top-level/lua-packages.nix
+++ b/pkgs/top-level/lua-packages.nix
@@ -267,12 +267,11 @@ rec {
       '';
 
       meta = {
-        broken = stdenv.hostPlatform.isDarwin;
         description = "Lightweight UNIX I/O and POSIX binding for Lua";
         homepage = "https://www.gitano.org.uk/luxio/";
         license = lib.licenses.mit;
         maintainers = with lib.maintainers; [ richardipsum ];
-        platforms = lib.platforms.unix;
+        platforms = lib.platforms.linux;
       };
     }
   ) { };
