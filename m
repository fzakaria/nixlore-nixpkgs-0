From: "ctrl-kitty" <xlinuxfriendx@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/starship: add package to systemPackages
Date: Thu, 15 Jan 2026 10:23:50 +0000
Message-ID: <480326.patch.da84f1c3ec27@nixpkgs.nixlore.dev>
In-Reply-To: <480326@nixpkgs.nixlore.dev>
References: <480326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480326/commits/da84f1c3ec2756056cdb58baf387623ab18f87ef
X-GitHub-Login: ctrl-kitty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes #380540
---
 nixos/modules/programs/starship.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/programs/starship.nix b/nixos/modules/programs/starship.nix
index 97339c8119ec..83b3fcac9391 100644
--- a/nixos/modules/programs/starship.nix
+++ b/nixos/modules/programs/starship.nix
@@ -109,6 +109,7 @@ in
   };
 
   config = lib.mkIf cfg.enable {
+    environment.systemPackages = [ cfg.package ];
     programs.bash.${initOption} = ''
       if [[ $TERM != "dumb" ]]; then
         # don't set STARSHIP_CONFIG automatically if there's a user-specified
