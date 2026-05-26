From: "Siren" <avosirenfal@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/fontconfig: concatStringsSep -> concatStrings
Date: Tue, 26 May 2026 23:24:25 +0000
Message-ID: <524628.patch.b87e5beca208@nixpkgs.nixlore.dev>
In-Reply-To: <524628@nixpkgs.nixlore.dev>
References: <524628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524628/commits/b87e5beca208dc5c7f7f20d1090c6acb63c701d4
X-GitHub-Login: avosirenfal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: gabby <GenuineGabriella@gmail.com>
---
 nixos/modules/config/fonts/fontconfig.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/config/fonts/fontconfig.nix b/nixos/modules/config/fonts/fontconfig.nix
index 861b17cc96a2..16b22841ac14 100644
--- a/nixos/modules/config/fonts/fontconfig.nix
+++ b/nixos/modules/config/fonts/fontconfig.nix
@@ -154,7 +154,7 @@ let
       <fontconfig>
 
         <!-- User defined aliases -->
-        ${lib.concatStringsSep "" (lib.mapAttrsToList mkAliasBlock cfg.aliases)}
+        ${lib.concatStrings (lib.mapAttrsToList mkAliasBlock cfg.aliases)}
 
       </fontconfig>
     '';
