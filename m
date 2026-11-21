From: =?utf-8?q?=C2=B7=F0=90=91=91=F0=90=91=B4=F0=90=91=95=F0=90=91=91?= =?utf-8?q?=F0=90=91=A9=F0=90=91=A4?= <toastal@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] nixos/movim: use makeBinaryWrapper over an inline Dash script
Date: Sat, 21 Nov 2026 05:45:42 +0000
Message-ID: <591174.patch.9236ba372fd7@nixpkgs.nixlore.dev>
In-Reply-To: <591174@nixpkgs.nixlore.dev>
References: <591174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591174/commits/9236ba372fd71ddcc0bec57db9e0b4a5371ca847
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261121054542.A9StDWIf2bNI2XYp60SZCf2kJNtJKvq-jqYzinH9sPA@z>

This seems to exist effectively to curry in the appDir
---
 nixos/modules/services/web-apps/movim.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/services/web-apps/movim.nix b/nixos/modules/services/web-apps/movim.nix
index 801bacc53419..7a8bbd15d5ca 100644
--- a/nixos/modules/services/web-apps/movim.nix
+++ b/nixos/modules/services/web-apps/movim.nix
@@ -553,10 +553,8 @@ in
                     ln -s ${cfg.logDir} ${appDir}/log
                     ln -s ${cfg.runtimeDir}/cache ${appDir}/cache
                     # Expose PHP Composer for scripts
-                    mkdir -p $out/bin
-                    echo "#!${lib.getExe pkgs.dash}" >"$out/bin/movim-composer"
-                    echo "${finalAttrs.php.packages.composer}/bin/composer --working-dir="${appDir}" \"\$@\"" >>"$out/bin/movim-composer"
-                    chmod +x "$out/bin/movim-composer"
+                    makeBinaryWrapper "${lib.getBin finalAttrs.php.packages.composer}/bin/composer" "$out/bin/movim-composer" \
+                      --add-flags "--working-dir=${appDir}"
                   ''
                   + lib.optionalString (podConfigFlags != "") (
                     lib.concatStringsSep "\n" (
