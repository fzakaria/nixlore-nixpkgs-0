From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] home-assistant-custom-lovelace-modules.navbar-card: use finalAttrs, add update script, support aarch64-linux
Date: Sat, 18 Apr 2026 11:21:10 +0000
Message-ID: <508170.c4273526967@nixpkgs.nixlore.dev>
In-Reply-To: <508170@nixpkgs.nixlore.dev>
References: <508170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508170#issuecomment-4273526967
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The node modules are platform specific for some reason.

```patch
diff --git a/pkgs/servers/home-assistant/custom-lovelace-modules/navbar-card/package.nix b/pkgs/servers/home-assistant/custom-lovelace-modules/navbar-card/package.nix
index 84b3136f727f..e469c8a5a070 100644
--- a/pkgs/servers/home-assistant/custom-lovelace-modules/navbar-card/package.nix
+++ b/pkgs/servers/home-assistant/custom-lovelace-modules/navbar-card/package.nix
@@ -57,7 +57,10 @@ stdenv.mkDerivation (finalAttrs: {
     # Required else we get errors that our fixed-output derivation references store paths
     dontFixup = true;
 
-    outputHash = "sha256-F8nNDBl/BYhtwggaZd61oibYE4j5u7WPVjLG8P4UEcc=";
+    outputHash = {
+      "x86_64-linux" = "sha256-F8nNDBl/BYhtwggaZd61oibYE4j5u7WPVjLG8P4UEcc=";
+      "aarch64-linux" = "sha256-pd9P82wwmoNdDTMa92SmA2KgwnFIbXtoitcGP+QfOyk=";
+    }.${stdenv.hostPlatform.system} or (throw "navbar-card: unsupported platform");
     outputHashAlgo = "sha256";
     outputHashMode = "recursive";
   };
```
