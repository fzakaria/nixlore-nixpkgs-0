From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] jabcode-{reader,writer}: use overrideVariant pattern
Date: Wed, 01 Jul 2026 14:53:26 +0000
Message-ID: <537454.patch.802a7b4473c0@nixpkgs.nixlore.dev>
In-Reply-To: <537454@nixpkgs.nixlore.dev>
References: <537454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537454/commits/802a7b4473c00cb3538092b85ed87361da4f5d90
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updates the existing `by-name` variants of `jabcode` to utilize the
new `lib.customisation.overrideVariant` helper.

This replaces the manual `removeAttrs` passthrough boilerplate with
the standardized library function, ensuring downstream users retain
full `.override` capabilities without cluttering the package files.

Assisted-by: Gemini Pro 3.5
---
 pkgs/by-name/ja/jabcode-reader/package.nix | 12 +++++++-----
 pkgs/by-name/ja/jabcode-writer/package.nix | 12 +++++++-----
 2 files changed, 14 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/ja/jabcode-reader/package.nix b/pkgs/by-name/ja/jabcode-reader/package.nix
index f3dc305e0f6e..1159e356b883 100644
--- a/pkgs/by-name/ja/jabcode-reader/package.nix
+++ b/pkgs/by-name/ja/jabcode-reader/package.nix
@@ -1,11 +1,13 @@
 {
+  lib,
   jabcode,
   ...
 }@args:
 
-jabcode.override (
-  {
+lib.customisation.overrideVariant {
+  basePackage = jabcode;
+  variantOverrides = {
     subproject = "reader";
-  }
-  // removeAttrs args [ "jabcode" ]
-)
+  };
+  variantArgs = args;
+}
diff --git a/pkgs/by-name/ja/jabcode-writer/package.nix b/pkgs/by-name/ja/jabcode-writer/package.nix
index b00dc52937b0..06c4e542e61f 100644
--- a/pkgs/by-name/ja/jabcode-writer/package.nix
+++ b/pkgs/by-name/ja/jabcode-writer/package.nix
@@ -1,11 +1,13 @@
 {
+  lib,
   jabcode,
   ...
 }@args:
 
-jabcode.override (
-  {
+lib.customisation.overrideVariant {
+  basePackage = jabcode;
+  variantOverrides = {
     subproject = "writer";
-  }
-  // removeAttrs args [ "jabcode" ]
-)
+  };
+  variantArgs = args;
+}
