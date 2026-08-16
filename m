From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/mpd: use structuredAttrs instead of passAsFile
Date: Sun, 16 Aug 2026 13:08:26 +0000
Message-ID: <553316.patch.0ac0d22c2392@nixpkgs.nixlore.dev>
In-Reply-To: <553316@nixpkgs.nixlore.dev>
References: <553316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553316/commits/0ac0d22c2392522e0eba0df2f840eaf4f011ef9f
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In preparation for enabling structuredAttrs in writeTextFile

Tested via `nixosTests.mpd`
---
 nixos/modules/services/audio/mpd.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/services/audio/mpd.nix b/nixos/modules/services/audio/mpd.nix
index 38bbb4eab1c7..8da3a588e16a 100644
--- a/nixos/modules/services/audio/mpd.nix
+++ b/nixos/modules/services/audio/mpd.nix
@@ -84,12 +84,10 @@ let
           }
         }
       '';
-      passAsFile = [
-        "expectScript"
-      ];
+      __structuredAttrs = true;
     };
     checkPhase = ''
-      ${lib.getExe pkgs.buildPackages.expect} -f "$expectScriptPath"
+      printf "%s" "$expectScript" | ${lib.getExe pkgs.buildPackages.expect} -f -
     '';
   };
 
