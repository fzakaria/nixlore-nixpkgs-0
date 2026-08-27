From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/nextcloud: simplify imaginary configuration
Date: Thu, 27 Aug 2026 09:03:14 +0000
Message-ID: <556974.patch.1ebcbf6142e4@nixpkgs.nixlore.dev>
In-Reply-To: <556974@nixpkgs.nixlore.dev>
References: <556974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556974/commits/1ebcbf6142e49432c73e2f264b7345270ca8cc18
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/nextcloud.nix | 30 ++++++++++++-------
 1 file changed, 20 insertions(+), 10 deletions(-)

diff --git a/nixos/modules/services/web-apps/nextcloud.nix b/nixos/modules/services/web-apps/nextcloud.nix
index ab087cbce682..f3bd791ccd91 100644
--- a/nixos/modules/services/web-apps/nextcloud.nix
+++ b/nixos/modules/services/web-apps/nextcloud.nix
@@ -994,6 +994,20 @@ in
               "OC\\Preview\\TXT"
               "OC\\Preview\\OpenDocument"
             ];
+            defaultText = lib.literalExpression ''
+              [
+                "OC\\Preview\\PNG"
+                "OC\\Preview\\JPEG"
+                "OC\\Preview\\GIF"
+                "OC\\Preview\\BMP"
+                "OC\\Preview\\XBitmap"
+                "OC\\Preview\\Krita"
+                "OC\\Preview\\WebP"
+                "OC\\Preview\\MarkDown"
+                "OC\\Preview\\TXT"
+                "OC\\Preview\\OpenDocument"
+              ]
+            '';
             description = ''
               The preview providers that should be explicitly enabled.
             '';
@@ -1624,16 +1638,12 @@ in
             # https://docs.nextcloud.com/server/latest/admin_manual/installation/server_tuning.html#previews
             (lib.mkIf cfg.imaginary.enable {
               preview_imaginary_url = "http://${config.services.imaginary.address}:${toString config.services.imaginary.port}";
-
-              # Imaginary replaces a few of the built-in providers, so the default value has to be adjusted.
-              enabledPreviewProviders = lib.mkDefault [
-                "OC\\Preview\\Imaginary"
-                "OC\\Preview\\ImaginaryPDF"
-                "OC\\Preview\\Krita"
-                "OC\\Preview\\MarkDown"
-                "OC\\Preview\\TXT"
-                "OC\\Preview\\OpenDocument"
-              ];
+              enabledPreviewProviders = lib.mkOptionDefault (
+                lib.mkBefore [
+                  "OC\\Preview\\Imaginary"
+                  "OC\\Preview\\ImaginaryPDF"
+                ]
+              );
             })
           ];
         };
