From: "Will Fancher" <elvishjerricco@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/61] nixos/console: Drop scripted stage 1
Date: Mon, 12 Oct 2026 01:05:21 +0000
Message-ID: <573038.patch.df389ae393c7@nixpkgs.nixlore.dev>
In-Reply-To: <573038@nixpkgs.nixlore.dev>
References: <573038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573038/commits/df389ae393c721a799c5a4175377fabdbb726723
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/config/console.nix | 33 --------------------------------
 1 file changed, 33 deletions(-)

diff --git a/nixos/modules/config/console.nix b/nixos/modules/config/console.nix
index 2b8759a46e62..194b8d68bae5 100644
--- a/nixos/modules/config/console.nix
+++ b/nixos/modules/config/console.nix
@@ -172,18 +172,6 @@ in
           # Provide kbd with additional packages.
           environment.etc.kbd.source = "${consoleEnv pkgs.kbd}/share";
 
-          boot.initrd.preLVMCommands = lib.mkIf (!config.boot.initrd.systemd.enable) (
-            lib.mkBefore ''
-              kbd_mode ${if isUnicode then "-u" else "-a"} -C /dev/console
-              printf "\033%%${if isUnicode then "G" else "@"}" >> /dev/console
-              loadkmap < ${optimizedKeymap}
-
-              ${lib.optionalString (cfg.earlySetup && cfg.font != null) ''
-                setfont -C /dev/console $extraUtils/share/consolefonts/font.psf
-              ''}
-            ''
-          );
-
           boot.initrd.systemd.contents = {
             "/etc/vconsole.conf".source = vconsoleConf cfg.earlySetup;
             # Add everything if we want full console setup...
@@ -246,27 +234,6 @@ in
             "vt.default_blu=${makeColor 2 cfg.colors}"
           ];
         })
-
-        (lib.mkIf (cfg.earlySetup && cfg.font != null && !config.boot.initrd.systemd.enable) {
-          boot.initrd.extraUtilsCommands = ''
-            mkdir -p $out/share/consolefonts
-            ${
-              if lib.substring 0 1 cfg.font == "/" then
-                ''
-                  font="${cfg.font}"
-                ''
-              else
-                ''
-                  font="$(echo ${consoleEnv pkgs.kbd}/share/consolefonts/${cfg.font}.*)"
-                ''
-            }
-            if [[ $font == *.gz ]]; then
-              gzip -cd $font > $out/share/consolefonts/font.psf
-            else
-              cp -L $font $out/share/consolefonts/font.psf
-            fi
-          '';
-        })
       ]
     ))
   ];
