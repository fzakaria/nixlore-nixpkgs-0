From: "cinereal" <cinereal@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] top-level/packages-info: index desktop entries
Date: Wed, 26 Aug 2026 21:48:55 +0000
Message-ID: <556838.patch.1fedd52544e8@nixpkgs.nixlore.dev>
In-Reply-To: <556838@nixpkgs.nixlore.dev>
References: <556838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556838/commits/1fedd52544e80c06fb440d75ed44b6879275d9c0
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`packages.json` carries no way to tell a graphical application from a command
line one, which type of file it opens, or which icon represents it, so
consumers such as nixos-search cannot present packages the way an application
browser would.

Emit a `desktopEntries` field, holding the type, name, generic name, comment,
icon, keywords, MIME types, categories, `NoDisplay` flag and translations of
every desktop item the package declares through `desktopItems` or
`passthru.desktopItem`.

Reading an item is its own file, `pkgs/top-level/desktop-entries.nix`, so
`pkgs/test/top-level` can exercise it directly: that the values
`makeDesktopItem` hands over through `passthru` and the file it renders agree,
and that the shapes packages use in practice survive it.

The schema `version` stays `"2"`, as the change is purely additive.

Assisted-by: Claude Code:claude-opus-5

Signed-off-by: cinereal <cinereal@riseup.net>
---
 pkgs/test/top-level/default.nix    | 126 +++++++++++++++++++++++++++++
 pkgs/top-level/desktop-entries.nix | 114 ++++++++++++++++++++++++++
 pkgs/top-level/packages-info.nix   |   7 ++
 3 files changed, 247 insertions(+)
 create mode 100644 pkgs/top-level/desktop-entries.nix

diff --git a/pkgs/test/top-level/default.nix b/pkgs/test/top-level/default.nix
index cba4ad12a364..645ca5489a33 100644
--- a/pkgs/test/top-level/default.nix
+++ b/pkgs/test/top-level/default.nix
@@ -129,4 +129,130 @@ lib.recurseIntoAttrs {
     in
     assert pkgs.config.allowVariants -> (all.hello == all-reversed.hello);
     pkgs.emptyFile;
+
+  # `makeDesktopItem`'s `passthru` and file-parsed info have to agree
+  desktopEntries =
+    let
+      inherit (import ../../top-level/desktop-entries.nix { inherit lib; })
+        entriesOf
+        parseDesktopEntry
+        ;
+
+      item = pkgs.makeDesktopItem {
+        name = "test-entry";
+        desktopName = "Test Entry";
+        genericName = "Tester";
+        comment = "Exercises the desktop entry index";
+        exec = "test-entry %U";
+        icon = "test-entry";
+        keywords = [
+          "one"
+          "two"
+        ];
+        mimeTypes = [
+          "text/plain"
+          "x-scheme-handler/test"
+        ];
+        categories = [
+          "Utility"
+          "Development"
+        ];
+        noDisplay = true;
+        extraConfig = {
+          "Name[de]" = "Testeintrag";
+          "Comment[de]" = "Uebt den Index";
+          "Keywords[de]" = "eins;zwei";
+          "X-Test-Not-Localized" = "ignored";
+        };
+      };
+
+      # Entries not from `makeDesktopItem` won't expose their info by `passthru`
+      rendered = pkgs.writeText "test-entry.desktop" item.text;
+
+      entry = {
+        type = "Application";
+        desktopName = "Test Entry";
+        genericName = "Tester";
+        comment = "Exercises the desktop entry index";
+        icon = "test-entry";
+        keywords = [
+          "one"
+          "two"
+        ];
+        mimeTypes = [
+          "text/plain"
+          "x-scheme-handler/test"
+        ];
+        categories = [
+          "Utility"
+          "Development"
+        ];
+        noDisplay = true;
+        localized.de = {
+          desktopName = "Testeintrag";
+          comment = "Uebt den Index";
+          keywords = [
+            "eins"
+            "zwei"
+          ];
+        };
+      };
+
+      tests = {
+        passthru = {
+          expr = entriesOf { desktopItems = [ item ]; };
+          expected = [ entry ];
+        };
+
+        # The rendered file must parse back to what the passthru gave
+        renderedFallback = {
+          expr = entriesOf { desktopItems = [ rendered ]; };
+          expected = [ entry ];
+        };
+
+        # `desktopItems` is not always a list; some packages assign a bare item
+        bareItem = {
+          expr = entriesOf { desktopItems = item; };
+          expected = [ entry ];
+        };
+
+        # The other way an item reaches a package
+        passthruDesktopItem = {
+          expr = entriesOf { passthru.desktopItem = item; };
+          expected = [ entry ];
+        };
+
+        # A plain path into `$src` has nothing to read, so it is skipped
+        plainPath = {
+          expr = entriesOf { desktopItems = [ "share/applications/test-entry.desktop" ]; };
+          expected = [ ];
+        };
+
+        # What almost every package is
+        noItems = {
+          expr = entriesOf { };
+          expected = [ ];
+        };
+
+        # A trailing action section must not leak into the entry
+        firstSectionOnly = {
+          expr =
+            (parseDesktopEntry ''
+              [Desktop Entry]
+              Type=Application
+              Name=First
+
+              [Desktop Action new]
+              Name=Second
+            '').desktopName;
+          expected = "First";
+        };
+      };
+
+      failed = lib.filterAttrs (_: test: test.expr != test.expected) tests;
+    in
+    assert lib.assertMsg (failed == { }) ''
+      tests.top-level.desktopEntries: ${lib.concatStringsSep ", " (lib.attrNames failed)} failed
+      ${lib.generators.toPretty { } failed}'';
+    pkgs.emptyFile;
 }
diff --git a/pkgs/top-level/desktop-entries.nix b/pkgs/top-level/desktop-entries.nix
new file mode 100644
index 000000000000..cf870ae54df3
--- /dev/null
+++ b/pkgs/top-level/desktop-entries.nix
@@ -0,0 +1,114 @@
+# Desktop entries for `packages.json`'s `desktopEntries` from `makeDesktopItem`.
+# Evaluation only sees the entries nixpkgs itself constructs; a consumer merges this
+# with an index read from built packages, which uses the same schema.
+{ lib }:
+
+let
+  # Discard context to serialize entries with store paths
+  discardContext =
+    value: if value == null then null else builtins.unsafeDiscardStringContext (toString value);
+
+  splitSemicolons = value: lib.filter (item: item != "") (lib.splitString ";" value);
+
+  # Keys that support localizing, like `Name[de]`
+  localizedFields = {
+    "Name" = "desktopName";
+    "GenericName" = "genericName";
+    "Comment" = "comment";
+    "Keywords" = "keywords";
+    "Icon" = "icon";
+  };
+
+  discardLocalized = lib.mapAttrs (
+    _locale:
+    lib.mapAttrs (
+      field: value: if field == "keywords" then lib.map discardContext value else discardContext value
+    )
+  );
+
+  # Parse a `.desktop` file: get the first section (up to the next `\n[`)
+  parseDesktopEntry =
+    text:
+    let
+      body = lib.splitString "\n" (lib.head (lib.splitString "\n[" text));
+      # Also drops the `[Desktop Entry]` header (no `=`)
+      kv = lib.filter (lib.hasInfix "=") body;
+      attrs = lib.listToAttrs (
+        lib.map (line: {
+          name = lib.head (lib.splitString "=" line);
+          value = lib.concatStringsSep "=" (lib.tail (lib.splitString "=" line));
+        }) kv
+      );
+      localized = lib.foldl' (
+        acc: key:
+        let
+          parts = lib.splitString "[" key;
+          name = lib.head parts;
+        in
+        if lib.length parts != 2 || !(localizedFields ? ${name}) then
+          acc
+        else
+          let
+            locale = lib.removeSuffix "]" (lib.elemAt parts 1);
+            field = localizedFields.${name};
+          in
+          acc
+          // {
+            ${locale} = (acc.${locale} or { }) // {
+              ${field} = if field == "keywords" then splitSemicolons attrs.${key} else attrs.${key};
+            };
+          }
+      ) { } (lib.attrNames attrs);
+    in
+    {
+      type = attrs.Type or null;
+      desktopName = attrs.Name or null;
+      genericName = attrs.GenericName or null;
+      comment = attrs.Comment or null;
+      icon = attrs.Icon or null;
+      keywords = splitSemicolons (attrs.Keywords or "");
+      mimeTypes = splitSemicolons (attrs.MimeType or "");
+      categories = splitSemicolons (attrs.Categories or "");
+      noDisplay = attrs.NoDisplay or "" == "true";
+      inherit localized;
+    };
+
+  # Unify `makeDesktopItem`'s passthru and rendered files
+  entryOf =
+    item:
+    let
+      entry =
+        item.passthru.desktopEntry or (parseDesktopEntry (builtins.unsafeDiscardStringContext item.text));
+    in
+    {
+      type = discardContext entry.type;
+      desktopName = discardContext entry.desktopName;
+      genericName = discardContext entry.genericName;
+      comment = discardContext entry.comment;
+      icon = discardContext entry.icon;
+      keywords = lib.map discardContext entry.keywords;
+      mimeTypes = lib.map discardContext entry.mimeTypes;
+      categories = lib.map discardContext entry.categories;
+      noDisplay = entry.noDisplay or null == true;
+      localized = discardLocalized entry.localized;
+    };
+
+  # An item given as a plain path into `$src` carries nothing at eval time
+  hasEntry = item: lib.isDerivation item && (((item.passthru or { }) ? desktopEntry) || item ? text);
+in
+{
+  inherit parseDesktopEntry;
+
+  # `desktopItems` may be a bare item rather than a list of them.
+  entriesOf =
+    package:
+    lib.pipe
+      (
+        lib.toList (package.desktopItems or [ ])
+        ++ lib.optional ((package.passthru or { }) ? desktopItem) package.passthru.desktopItem
+      )
+      [
+        (lib.filter hasEntry)
+        (lib.map entryOf)
+      ];
+}
diff --git a/pkgs/top-level/packages-info.nix b/pkgs/top-level/packages-info.nix
index 04f5f42cdfaa..f2673418d5ad 100644
--- a/pkgs/top-level/packages-info.nix
+++ b/pkgs/top-level/packages-info.nix
@@ -5,6 +5,9 @@
 let
   pkgs = import ../.. { config = import ./packages-config.nix; };
   inherit (pkgs) lib;
+
+  inherit (import ./desktop-entries.nix { inherit lib; }) entriesOf;
+
   generateInfo =
     path: value:
     let
@@ -12,6 +15,9 @@ let
         if path == [ "AAAAAASomeThingsFailToEvaluate" ] || !(lib.isAttrs value) then
           [ ]
         else if lib.isDerivation value then
+          let
+            entries = entriesOf value;
+          in
           [
             {
               name = lib.showAttrPath path;
@@ -33,6 +39,7 @@ let
                 # the optional pattern from above.
                 pname = value.pname or value.name;
                 version = value.version or "";
+                ${if entries != [ ] then "desktopEntries" else null} = entries;
               };
             }
           ]
