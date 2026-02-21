From: "Steven Allen" <steven@stebalien.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/libretranslate: switch to minisbd by default
Date: Sat, 21 Feb 2026 19:27:11 +0000
Message-ID: <492844.patch.34e92a83697d@nixpkgs.nixlore.dev>
In-Reply-To: <492844@nixpkgs.nixlore.dev>
References: <492844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492844/commits/34e92a83697d83667fdf00ee3f2bbdf8ef410cce
X-GitHub-Login: Stebalien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Libretranslate defaults to MINISBD in their default docker entrypoint
[2], unless something else has been configured.

[2] https://github.com/LibreTranslate/LibreTranslate/blob/main/scripts/entrypoint.sh
---
 nixos/modules/services/web-apps/libretranslate.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/web-apps/libretranslate.nix b/nixos/modules/services/web-apps/libretranslate.nix
index 266f9c0e2dad..476726f7088c 100644
--- a/nixos/modules/services/web-apps/libretranslate.nix
+++ b/nixos/modules/services/web-apps/libretranslate.nix
@@ -131,13 +131,13 @@ in
           ];
           description = ''
             Sentence boundary detection.
-            - default: Argos's default behavior
+            - default: upstream Argos's default behavior
             - argostranslate: Argos's Translate's SBD
             - stanza: use Stanza for sentence splitting
             - spacy: use SPACY for sentence splitting
-            - minisbd: use minisbd for sentence splitting
+            - minisbd: use minisbd for sentence splitting (recommended by languagetool)
           '';
-          default = "default";
+          default = "minisbd";
           example = "spacy";
         };
       };
