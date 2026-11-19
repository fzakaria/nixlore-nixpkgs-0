From: "Devin Droddy" <devin@justdeeevin.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/steam: use 64-bit extest
Date: Thu, 19 Nov 2026 18:30:16 +0000
Message-ID: <590551.patch.fefa8f80ed2c@nixpkgs.nixlore.dev>
In-Reply-To: <590551@nixpkgs.nixlore.dev>
References: <590551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590551/commits/fefa8f80ed2c37ce9e2628c4ca6b26afe004a0d2
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now that the steam client is 64-bit, the extest library needs to be 64-bit in order to work.

(cherry picked from commit 6e166a163eb23a83485b1c68597bb17c3e0852cb)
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
