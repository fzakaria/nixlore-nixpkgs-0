From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] signal-desktop: 7.73.0 -> 7.75.1
Date: Wed, 15 Oct 2025 15:32:29 +0000
Message-ID: <452197.rc2433046420@nixpkgs.nixlore.dev>
In-Reply-To: <452197.patch.936aa39307a6@nixpkgs.nixlore.dev>
References: <452197@nixpkgs.nixlore.dev> <452197.patch.936aa39307a6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452197#discussion_r2433046420
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/si/signal-desktop/ringrtc.nix b/pkgs/by-name/si/signal-desktop/ringrtc.nix
> @@ -19,16 +19,16 @@ let
>  in
>  rustPlatform.buildRustPackage (finalAttrs: {
>    pname = "ringrtc";
> -  version = "2.58.1";
> +  version = "2.59.0";

Let's also add validation to prevent version mismatch in the future:

```diff
diff --git a/pkgs/by-name/si/signal-desktop/ringrtc.nix b/pkgs/by-name/si/signal-desktop/ringrtc.nix
index b1cf5cbe46..c3c40bc437 100644
--- a/pkgs/by-name/si/signal-desktop/ringrtc.nix
+++ b/pkgs/by-name/si/signal-desktop/ringrtc.nix
@@ -30,6 +30,11 @@
 
   cargoHash = "sha256-n+1pe202U2lljisSRBWeVvuBLyp7jhXG+ovDDi5WV8Q=";
 
+  preConfigure = ''
+    # Cehck for matching webrtc version
+    grep 'webrtc.version=${webrtc.version}' config/version.properties
+  '';
+
   cargoBuildFlags = [
     "-p"
     "ringrtc"
diff --git a/pkgs/by-name/si/signal-desktop/webrtc.nix b/pkgs/by-name/si/signal-desktop/webrtc.nix
index 2e586d52cb..efacae7785 100644
--- a/pkgs/by-name/si/signal-desktop/webrtc.nix
+++ b/pkgs/by-name/si/signal-desktop/webrtc.nix
@@ -34,7 +34,7 @@
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "signal-webrtc";
-  version = finalAttrs.gclientDeps."src".path.rev;
+  version = finalAttrs.gclientDeps."src".path.tag;
 
   gclientDeps = gclient2nix.importGclientDeps ./webrtc-sources.json;
   sourceRoot = "src";
```
