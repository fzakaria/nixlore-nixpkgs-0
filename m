From: "Devin Droddy" <devin@justdeeevin.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/steam: use 64-bit extest
Date: Fri, 13 Nov 2026 16:23:52 +0000
Message-ID: <587752.patch.6e166a163eb2@nixpkgs.nixlore.dev>
In-Reply-To: <587752@nixpkgs.nixlore.dev>
References: <587752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587752/commits/6e166a163eb23a83485b1c68597bb17c3e0852cb
X-GitHub-Login: justDeeevin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now that the steam client is 64-bit, the extest library needs to be 64-bit in order to work.
---
 nixos/modules/programs/steam.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/programs/steam.nix b/nixos/modules/programs/steam.nix
index 6b9cb8767dc3..7f03504f9ad3 100644
--- a/nixos/modules/programs/steam.nix
+++ b/nixos/modules/programs/steam.nix
@@ -62,7 +62,7 @@ in
               STEAM_EXTRA_COMPAT_TOOLS_PATHS = extraCompatPaths;
             })
             // (lib.optionalAttrs cfg.extest.enable {
-              LD_PRELOAD = "${pkgs.pkgsi686Linux.extest}/lib/libextest.so";
+              LD_PRELOAD = "${pkgs.extest}/lib/libextest.so";
             })
             // (prev.extraEnv or { });
           extraLibraries =
