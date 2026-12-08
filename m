From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pirate-radio-launcher: init at 0.14.0
Date: Tue, 08 Dec 2026 16:58:33 +0000
Message-ID: <598414.rc4844449954@nixpkgs.nixlore.dev>
In-Reply-To: <598414.patch.4d53bc0a2fe5@nixpkgs.nixlore.dev>
References: <598414@nixpkgs.nixlore.dev> <598414.patch.4d53bc0a2fe5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598414#discussion_r4844449954
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/pirate-radio-launcher/package.nix b/pkgs/by-name/pi/pirate-radio-launcher/package.nix
> @@ -0,0 +1,62 @@
> [...]
> +    runHook preInstall
> +
> +    mkdir $out
> +    mv usr/* $out
> +
> +    runHook postInstall
> +  '';
> +

We need an `updateScript` regex here, or else the update bot will look for a new version and find upstream tags that do not match and it will fail with a 404. 

```diff
--- a/pkgs/by-name/pi/pirate-radio-launcher/package.nix
+++ b/pkgs/by-name/pi/pirate-radio-launcher/package.nix
@@ -11,6 +11,7 @@
   cairo,
   webkitgtk_4_1,
   libsoup_3,
+  nix-update-script,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -50,6 +51,13 @@ stdenv.mkDerivation (finalAttrs: {
     runHook postInstall
   '';
 
+  passthru.updateScript = nix-update-script {
+    extraArgs = [
+      "--version-regex"
+      "^launcher-v([0-9.]+)$"
+    ];
+  };
+
   meta = {
     description = "Unofficial launcher for the game Knockout City";
     homepage = "https://kocity.cc/launcher";
```
