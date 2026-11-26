From: "ooonea" <35407790+ooonea@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/plymouth: detect theme dependencies by directory
Date: Thu, 26 Nov 2026 14:25:33 +0000
Message-ID: <593655.patch.bb86ac9d9376@nixpkgs.nixlore.dev>
In-Reply-To: <593655@nixpkgs.nixlore.dev>
References: <593655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593655/commits/bb86ac9d93765d133ba9748a8beb2acf7c3671f7
X-GitHub-Login: ooonea
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenAI Codex (GPT-6)
---
 nixos/modules/system/boot/plymouth.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/system/boot/plymouth.nix b/nixos/modules/system/boot/plymouth.nix
index 6a7772b64404..ab56f6fbdaf2 100644
--- a/nixos/modules/system/boot/plymouth.nix
+++ b/nixos/modules/system/boot/plymouth.nix
@@ -263,7 +263,7 @@ in
             mkdir -p $out/${cfg.theme}
             cp -r ${themesEnv}/share/plymouth/themes/${cfg.theme}/* $out/${cfg.theme}
             # Copy more themes if the theme depends on others
-            for theme in $(grep -hRo '/share/plymouth/themes/.*$' $out | xargs -n1 basename); do
+            for theme in $(grep -hREo '/share/plymouth/themes/[^/[:space:]]+' "$out" | cut -d/ -f5 | sort -u); do
                 if [[ -d "${themesEnv}/share/plymouth/themes/$theme" ]]; then
                     if [[ ! -d "$out/$theme" ]]; then
                       echo "Adding dependent theme: $theme"
