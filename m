From: "Skye Soss" <skye@soss.website>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] esdb: fix meta.license
Date: Mon, 09 Nov 2026 13:37:58 +0000
Message-ID: <585467.patch.3a42198914d9@nixpkgs.nixlore.dev>
In-Reply-To: <585467@nixpkgs.nixlore.dev>
References: <585467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585467/commits/3a42198914d9bfe71d7a54aa372130e248a2e987
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This also adds the advancedCrypticsDictionary and bsdMarkModifications
licenses to lib/licenses.
---
 lib/licenses/licenses.nix        | 10 ++++++++++
 pkgs/by-name/es/esdb/package.nix | 21 ++++++++++++++++++++-
 2 files changed, 30 insertions(+), 1 deletion(-)

diff --git a/lib/licenses/licenses.nix b/lib/licenses/licenses.nix
index 1d4f27c99aa5..b68f03928c5a 100644
--- a/lib/licenses/licenses.nix
+++ b/lib/licenses/licenses.nix
@@ -42,6 +42,11 @@ lib.mapAttrs mkLicense (
       spdxId = "Adobe-Utopia";
     };
 
+    advancedCrypticsDictionary = {
+      fullName = "Advanced Cryptics Dictionary";
+      spdxId = "Advanced-Cryptics-Dictionary";
+    };
+
     afl20 = {
       spdxId = "AFL-2.0";
       fullName = "Academic Free License v2.0";
@@ -285,6 +290,11 @@ lib.mapAttrs mkLicense (
       fullName = "BSD Source Code Attribution";
     };
 
+    bsdMarkModifications = {
+      spdxId = "BSD-Mark-Modifications";
+      fullName = "BSD Mark Modifications License";
+    };
+
     bsl11 = {
       spdxId = "BUSL-1.1";
       fullName = "Business Source License 1.1";
diff --git a/pkgs/by-name/es/esdb/package.nix b/pkgs/by-name/es/esdb/package.nix
index f3f1a40bf84c..9a1a09f30763 100644
--- a/pkgs/by-name/es/esdb/package.nix
+++ b/pkgs/by-name/es/esdb/package.nix
@@ -118,7 +118,26 @@ stdenv.mkDerivation (finalAttrs: {
 
   meta = {
     description = "Spell checker oriented word lists";
-    license = lib.licenses.mit;
+    license =
+      with lib.licenses;
+      AND [
+        # non-AU scowl wordlists
+        (mkLicense {
+          shortName = "scowl";
+          fullName = "SCOWL License";
+          url = "https://github.com/en-wl/wordlist/blob/rel-${finalAttrs.version}/Copyright";
+        })
+        # AU scowl wordlists
+        # SPDX HPND-sell-variant, but with "this array" instead of "this software"
+        (mkLicense {
+          shortName = "scowl-au";
+          fullName = "SCOWL Australian English License (Titze)";
+          url = "https://github.com/en-wl/wordlist/blob/rel-${finalAttrs.version}/Copyright";
+        })
+        advancedCrypticsDictionary
+        # hunspell dictionaries
+        bsdMarkModifications
+      ];
     maintainers = [ lib.maintainers.raskin ];
     platforms = lib.platforms.unix;
     homepage = "https://wordlist.aspell.net/";
