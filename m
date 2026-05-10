From: "Michael Hoang" <enzime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] formats/plist: support base64 encoded binary data
Date: Sun, 10 May 2026 11:28:50 +0000
Message-ID: <518660.patch.20216cc8783d@nixpkgs.nixlore.dev>
In-Reply-To: <518660@nixpkgs.nixlore.dev>
References: <518660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518660/commits/20216cc8783d568f7db110db62a3d119337367c0
X-GitHub-Login: Enzime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/release-notes/rl-2605.section.md          |  2 ++
 .../development/settings-options.section.md   |  2 ++
 pkgs/pkgs-lib/formats.nix                     |  4 ++++
 pkgs/pkgs-lib/tests/formats.nix               | 24 +++++++++++++++++++
 4 files changed, 32 insertions(+)

diff --git a/doc/release-notes/rl-2605.section.md b/doc/release-notes/rl-2605.section.md
index 5953d676210c..58a4ff2081f2 100644
--- a/doc/release-notes/rl-2605.section.md
+++ b/doc/release-notes/rl-2605.section.md
@@ -407,6 +407,8 @@ gnuradioMinimal.override {
 
 ### Additions and Improvements {#sec-nixpkgs-release-26.05-lib-additions-improvements}
 
+- `pkgs.formats.plist` now supports emitting binary data (base64 encoded inside `<data>` tags) via the new constructor `lib.mkPlistData` and matching option type `lib.types.plistData`.
+
 - The builder `php.buildComposerProject2` for PHP applications has been improved for better reliability and stability.
 
 - The `services.drupal` module has a few improvements aimed at making it better for installing custom Drupal instances, namely a new `webRoot` option for identifying custom webroots in source code, a new `configRoot` option for identifying and synchronizing config yamls onto NixOS, and a some new settings for managing variable content and filepaths.
diff --git a/nixos/doc/manual/development/settings-options.section.md b/nixos/doc/manual/development/settings-options.section.md
index f3257a56d71b..519d2eb4e9d7 100644
--- a/nixos/doc/manual/development/settings-options.section.md
+++ b/nixos/doc/manual/development/settings-options.section.md
@@ -376,6 +376,8 @@ have a predefined type and string generator already declared under
 
     It returns a set with Property list (plist) specific attributes `type` and `generate` as specified [below](#pkgs-formats-result).
 
+    Binary `<data>` values can be produced with `lib.mkPlistData "<base64>"`.
+
 `pkgs.formats.pythonVars` { }
 
 :   A function taking an empty attribute set (for future extensibility)
diff --git a/pkgs/pkgs-lib/formats.nix b/pkgs/pkgs-lib/formats.nix
index 46a0dfcfcfe9..c3da32def021 100644
--- a/pkgs/pkgs-lib/formats.nix
+++ b/pkgs/pkgs-lib/formats.nix
@@ -55,6 +55,7 @@ let
     nullOr
     oneOf
     path
+    plistData
     str
     submodule
     ;
@@ -1037,6 +1038,9 @@ optionalAttrs allowAliases aliases
         let
           valueType =
             nullOr (oneOf [
+              # Must precede attrsOf so a tagged plistData attrset matches as
+              # the marker rather than as a generic attrset.
+              plistData
               bool
               int
               float
diff --git a/pkgs/pkgs-lib/tests/formats.nix b/pkgs/pkgs-lib/tests/formats.nix
index f1da9041ea79..20c46580397e 100644
--- a/pkgs/pkgs-lib/tests/formats.nix
+++ b/pkgs/pkgs-lib/tests/formats.nix
@@ -1116,6 +1116,30 @@ runBuildTests {
       </plist>'';
   };
 
+  PlistData = shouldPass {
+    format = formats.plist { };
+    input = {
+      holdShortcut = {
+        secureData = lib.mkPlistData "YnBsaXN0MDA=";
+        string = "⌘";
+      };
+    };
+    expected = ''
+      <?xml version="1.0" encoding="UTF-8"?>
+      <!DOCTYPE plist PUBLIC "-//Apple Computer//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
+      <plist version="1.0">
+      <dict>
+      ''\t<key>holdShortcut</key>
+      ''\t<dict>
+      ''\t''\t<key>secureData</key>
+      ''\t''\t<data>YnBsaXN0MDA=</data>
+      ''\t''\t<key>string</key>
+      ''\t''\t<string>⌘</string>
+      ''\t</dict>
+      </dict>
+      </plist>'';
+  };
+
   hcl1Atoms = shouldPass {
     format = formats.hcl1 { };
     input = {
