From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pirate-radio-launcher: init at 0.14.0
Date: Tue, 08 Dec 2026 16:48:24 +0000
Message-ID: <598414.rc4844310343@nixpkgs.nixlore.dev>
In-Reply-To: <598414.rc4844184626@nixpkgs.nixlore.dev>
References: <598414@nixpkgs.nixlore.dev> <598414.rc4844184626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598414#discussion_r4844310343
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/pirate-radio-launcher/package.nix b/pkgs/by-name/pi/pirate-radio-launcher/package.nix
> @@ -0,0 +1,62 @@
> [...]
> +
> +  meta = {
> +    description = "Unofficial launcher for the game Knockout City";
> +    homepage = "https://kocity.cc/launcher";
> +    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
> +    license = lib.licenses.unfree;
> +    maintainers = [ lib.maintainers.liamthexpl0rer ];
> +    mainProgram = "launcher";

A quick diff suggestion, if you decide to rename it: 

```diff
--- a/pkgs/by-name/pi/pirate-radio-launcher/package.nix
+++ b/pkgs/by-name/pi/pirate-radio-launcher/package.nix
@@ -47,6 +47,17 @@ stdenv.mkDerivation (finalAttrs: {
     mkdir $out
     mv usr/* $out
 
+    mv $out/bin/launcher $out/bin/pirate-radio-launcher
+    for icon in $out/share/icons/hicolor/*/apps/launcher.png; do
+      mv "$icon" "$(dirname "$icon")/pirate-radio-launcher.png"
+    done
+    mv "$out/share/applications/Pirate Radio Launcher.desktop" \
+      $out/share/applications/pirate-radio-launcher.desktop
+    substituteInPlace $out/share/applications/pirate-radio-launcher.desktop \
+      --replace-fail "Exec=launcher" "Exec=pirate-radio-launcher" \
+      --replace-fail "StartupWMClass=launcher" "StartupWMClass=pirate-radio-launcher" \
+      --replace-fail "Icon=launcher" "Icon=pirate-radio-launcher"
+
     runHook postInstall
   '';
 
@@ -56,7 +67,7 @@ stdenv.mkDerivation (finalAttrs: {
     sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
     license = lib.licenses.unfree;
     maintainers = [ lib.maintainers.liamthexpl0rer ];
-    mainProgram = "launcher";
+    mainProgram = "pirate-radio-launcher";
     platforms = [ "x86_64-linux" ];
   };
 })
```
