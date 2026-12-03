From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coconutbattery: 4.2.0,192 -> 4.4.1,275
Date: Thu, 03 Dec 2026 14:57:46 +0000
Message-ID: <597061.r6172279184@nixpkgs.nixlore.dev>
In-Reply-To: <597061@nixpkgs.nixlore.dev>
References: <597061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597061#pullrequestreview-6172279184
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

`fetchzip` fails because the new zip also contains a `__MACOSX` folder. This diff fixes it, and the hash stays the same. Built on aarch64-darwin.

```diff
diff --git a/pkgs/by-name/co/coconutbattery/package.nix b/pkgs/by-name/co/coconutbattery/package.nix
index 3524043c5f0b..ffbdc7da9675 100644
--- a/pkgs/by-name/co/coconutbattery/package.nix
+++ b/pkgs/by-name/co/coconutbattery/package.nix
@@ -12,14 +12,15 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     url = "https://coconut-flavour.com/downloads/coconutBattery_${
       lib.replaceStrings [ "." "," ] [ "" "_" ] finalAttrs.version
     }.zip";
+    stripRoot = false;
     hash = "sha256-khHlN5I+8efOUlBWKh2dhehxKS9cZzR7+zNy8B8UKIc=";
   };
 
   installPhase = ''
     runHook preInstall
 
-    mkdir -p $out/Applications/coconutBattery.app
-    cp -R . $out/Applications/coconutBattery.app
+    mkdir -p $out/Applications
+    cp -R coconutBattery.app $out/Applications
 
     runHook postInstall
   '';
```
