From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] moon: 1.38.5 -> 1.41.2
Date: Thu, 04 Sep 2025 16:20:54 +0000
Message-ID: <440179.c3254499336@nixpkgs.nixlore.dev>
In-Reply-To: <440179@nixpkgs.nixlore.dev>
References: <440179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440179#issuecomment-3254499336
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After making the following changes on top of your PR, I did get a successful `1.40.1` build:
```patch
diff --git a/pkgs/by-name/mo/moon/package.nix b/pkgs/by-name/mo/moon/package.nix
index c81e4775ad..e6ac52e77b 100644
--- a/pkgs/by-name/mo/moon/package.nix
+++ b/pkgs/by-name/mo/moon/package.nix
@@ -9,20 +9,21 @@
   nix-update-script,
   installShellFiles,
   buildPackages,
+  writableTmpDirAsHomeHook,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "moon";
-  version = "1.39.4";
+  version = "1.40.1";
 
   src = fetchFromGitHub {
     owner = "moonrepo";
     repo = "moon";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-BiYEFLozO90Ec54kJiB0fw2Tad0MCm33hWcc/USdilA=";
+    hash = "sha256-oH/sQrHsfmO0JHOcA9axdAU2fXAACoE0WarNRiChc7I=";
   };
 
-  cargoHash = "sha256-akxoXMbriVOaEjL5m6OIMyFiqwuPhQMjrvehym2wmaw=";
+  cargoHash = "sha256-BUNaljRlZa3yTU+SMtxJRKhWEGUAg4Eo9p5d/tD56SI=";
 
   env = {
     RUSTFLAGS = "-C strip=symbols";
@@ -33,6 +34,7 @@
   nativeBuildInputs = [
     pkg-config
     installShellFiles
+    writableTmpDirAsHomeHook
   ];
 
   postInstall = lib.optionalString (stdenv.hostPlatform.emulatorAvailable buildPackages) (

```
Edit: I forgot to hit send on this comment, I see this is more or less duplicate. Sorry for that. `writableTmpDirAsHomeHook` is needed for the completions though, because it tries to touch `~/.moon/id`
