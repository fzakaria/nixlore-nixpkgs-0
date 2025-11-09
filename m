From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] nixos/i18n: Run nixfmt
Date: Sun, 09 Nov 2025 09:44:29 +0000
Message-ID: <460010.patch.26813ab5180a@nixpkgs.nixlore.dev>
In-Reply-To: <460010@nixpkgs.nixlore.dev>
References: <460010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460010/commits/26813ab5180a6d9d22a5db586f39bdf9ee22bd51
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/config/i18n.nix | 31 ++++++++++++++++---------------
 1 file changed, 16 insertions(+), 15 deletions(-)

diff --git a/nixos/modules/config/i18n.nix b/nixos/modules/config/i18n.nix
index fa2dc691d793..aa8f06d1c7f2 100644
--- a/nixos/modules/config/i18n.nix
+++ b/nixos/modules/config/i18n.nix
@@ -7,21 +7,22 @@
 let
   sanitizeUTF8Capitalization =
     lang: (lib.replaceStrings [ "utf8" "utf-8" "UTF8" ] [ "UTF-8" "UTF-8" "UTF-8" ] lang);
-  aggregatedLocales = lib.optionals (config.i18n.defaultLocale != "C") [
-    "${config.i18n.defaultLocale}/${config.i18n.defaultCharset}"
-  ]
-  ++ lib.pipe config.i18n.extraLocaleSettings [
-    # See description of extraLocaleSettings for why is this ignored here.
-    (x: lib.removeAttrs x [ "LANGUAGE" ])
-    (lib.mapAttrs (n: v: (sanitizeUTF8Capitalization v)))
-    # C locales are always installed
-    (lib.filterAttrs (n: v: v != "C"))
-    (lib.mapAttrsToList (LCRole: lang: lang + "/" + (config.i18n.localeCharsets.${LCRole} or "UTF-8")))
-  ]
-  ++ (map sanitizeUTF8Capitalization (
-    lib.optionals (builtins.isList config.i18n.extraLocales) config.i18n.extraLocales
-  ))
-  ++ (lib.optional (builtins.isString config.i18n.extraLocales) config.i18n.extraLocales);
+  aggregatedLocales =
+    lib.optionals (config.i18n.defaultLocale != "C") [
+      "${config.i18n.defaultLocale}/${config.i18n.defaultCharset}"
+    ]
+    ++ lib.pipe config.i18n.extraLocaleSettings [
+      # See description of extraLocaleSettings for why is this ignored here.
+      (x: lib.removeAttrs x [ "LANGUAGE" ])
+      (lib.mapAttrs (n: v: (sanitizeUTF8Capitalization v)))
+      # C locales are always installed
+      (lib.filterAttrs (n: v: v != "C"))
+      (lib.mapAttrsToList (LCRole: lang: lang + "/" + (config.i18n.localeCharsets.${LCRole} or "UTF-8")))
+    ]
+    ++ (map sanitizeUTF8Capitalization (
+      lib.optionals (builtins.isList config.i18n.extraLocales) config.i18n.extraLocales
+    ))
+    ++ (lib.optional (builtins.isString config.i18n.extraLocales) config.i18n.extraLocales);
 in
 {
   ###### interface
