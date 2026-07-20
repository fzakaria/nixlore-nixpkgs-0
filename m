From: "hatch01" <hatch01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zapzap: 6.5.2.5 -> 7.0
Date: Mon, 20 Jul 2026 10:11:26 +0000
Message-ID: <543474.r4733972963@nixpkgs.nixlore.dev>
In-Reply-To: <543474@nixpkgs.nixlore.dev>
References: <543474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543474#pullrequestreview-4733972963
X-GitHub-Login: hatch01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

To get a declarative dict definition, we could do this : 
```diff
diff --git a/pkgs/by-name/za/zapzap/package.nix b/pkgs/by-name/za/zapzap/package.nix
index f735eb08cfca..8b88d2ee80a7 100644
--- a/pkgs/by-name/za/zapzap/package.nix
+++ b/pkgs/by-name/za/zapzap/package.nix
@@ -1,10 +1,26 @@
 {
   lib,
   fetchFromGitHub,
+  fetchpatch,
   python3Packages,
   qt6,
+  runCommand,
+  hunspellDictsChromium,
+  dictionaries ? [
+    hunspellDictsChromium.en-us
+    hunspellDictsChromium.en-gb
+    hunspellDictsChromium.de-de
+    hunspellDictsChromium.fr-fr
+    hunspellDictsChromium.sv-se
+  ],
 }:
 
+let
+  qtwebengineDictionaries = runCommand "zapzap-qtwebengine-dictionaries" { } ''
+    mkdir -p $out
+    ${lib.concatMapStringsSep "\n" (d: "ln -s ${d} $out/${d.dictFileName}") dictionaries}
+  '';
+in
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "zapzap";
   version = "7.0";
@@ -53,7 +69,10 @@ python3Packages.buildPythonApplication (finalAttrs: {
 
   dontWrapQtApps = true;
   preFixup = ''
-    makeWrapperArgs+=("''${qtWrapperArgs[@]}")
+    makeWrapperArgs+=(
+      "''${qtWrapperArgs[@]}"
+      ${lib.optionalString (dictionaries != [ ]) ''--set QTWEBENGINE_DICTIONARIES_PATH "${qtwebengineDictionaries}"''}
+    )
   '';
 
   # has no tests
```

tested on my nixos PC and it is working fine.
