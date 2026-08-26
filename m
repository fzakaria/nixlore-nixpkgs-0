From: "cinereal" <cinereal@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] makeDesktopItem: expose entry metadata via passthru
Date: Wed, 26 Aug 2026 21:48:54 +0000
Message-ID: <556838.patch.da318df976bc@nixpkgs.nixlore.dev>
In-Reply-To: <556838@nixpkgs.nixlore.dev>
References: <556838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556838/commits/da318df976bca3475f997a283651102739dd7806
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Expose `makeDesktopItem`'s data through `passthru.desktopEntry`, so one can
see what icon or MIME types an item uses without parsing its file. Alongside
the entry's own fields, `localized` groups the translations that reach an item
through `extraConfig` as `Name[de]` and the like, keyed by locale.

`passthru` is not part of the derivation hash, so this causes no rebuilds.

Assisted-by: Claude Code:claude-opus-5

Signed-off-by: cinereal <cinereal@riseup.net>
---
 .../make-desktopitem/default.nix              | 48 +++++++++++++++++++
 1 file changed, 48 insertions(+)

diff --git a/pkgs/build-support/make-desktopitem/default.nix b/pkgs/build-support/make-desktopitem/default.nix
index 2d301e4e1a5c..bfca053a9079 100644
--- a/pkgs/build-support/make-desktopitem/default.nix
+++ b/pkgs/build-support/make-desktopitem/default.nix
@@ -129,6 +129,39 @@ lib.makeOverridable (
       else
         builtins.concatStringsSep ";" value;
 
+    # Translations, e.g. `Name[de]`. There is no argument for them, so
+    # `extraConfig` is the only way one reaches an item.
+    localizedFields = {
+      "Name" = "desktopName";
+      "GenericName" = "genericName";
+      "Comment" = "comment";
+      "Keywords" = "keywords";
+      "Icon" = "icon";
+    };
+
+    localized = lib.foldl' (
+      acc: key:
+      let
+        parts = lib.splitString "[" key;
+        name = lib.head parts;
+      in
+      if lib.length parts != 2 || !(localizedFields ? ${name}) then
+        acc
+      else
+        let
+          locale = lib.removeSuffix "]" (lib.elemAt parts 1);
+          field = localizedFields.${name};
+          value = extraConfig.${key};
+        in
+        acc
+        // {
+          ${locale} = (acc.${locale} or { }) // {
+            ${field} =
+              if field == "keywords" then lib.filter (item: item != "") (lib.splitString ";" value) else value;
+          };
+        }
+    ) { } (builtins.attrNames extraConfig);
+
     # The [Desktop Entry] section of the desktop file, as an attribute set.
     # Please keep in spec order.
     mainSection = {
@@ -203,5 +236,20 @@ lib.makeOverridable (
     destination = "${destination}/${name}.${extension}";
     text = builtins.concatStringsSep "\n" content;
     checkPhase = ''${buildPackages.desktop-file-utils}/bin/desktop-file-validate "$target"'';
+    # Read by `pkgs/top-level/desktop-entries.nix` for `packages.json`.
+    passthru.desktopEntry = {
+      inherit
+        type
+        desktopName
+        genericName
+        comment
+        icon
+        keywords
+        mimeTypes
+        categories
+        noDisplay
+        localized
+        ;
+    };
   }
 )
