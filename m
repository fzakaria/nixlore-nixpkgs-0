From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wheelwizard: init at 2.3.3
Date: Sun, 02 Nov 2025 18:23:18 +0000
Message-ID: <451649.r3408909434@nixpkgs.nixlore.dev>
In-Reply-To: <451649@nixpkgs.nixlore.dev>
References: <451649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451649#pullrequestreview-3408909434
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To use the from source build of avalonia:

```diff
--- a/pkgs/by-name/wh/wheelwizard/package.nix
+++ b/pkgs/by-name/wh/wheelwizard/package.nix
@@ -6,6 +6,7 @@
   fetchFromGitHub,
   makeDesktopItem,
   makeWrapper,
+  avalonia,
 }:
 buildDotnetModule rec {
   pname = "wheelwizard";
@@ -26,12 +27,17 @@
   dotnet-sdk = dotnetCorePackages.sdk_8_0-bin;
   dotnet-runtime = dotnetCorePackages.runtime_8_0-bin;
   nugetDeps = ./deps.json;
+  mapNuGetDependencies = true;
 
   nativeBuildInputs = [
     makeWrapper
     desktop-file-utils
   ];
 
+  buildInputs = [
+    avalonia
+  ];
+
   installPhase = ''
     runHook preInstall

```

You have to regenerate `deps.json` afterwards (using `wheelwizard.fetch-deps`). You can confirm it's using the nixpkgs version as `$out/bin` won't contain `libAvaloniaNative.dylib` anymore:

```
❯ ls result/bin/
libHarfBuzzSharp.dylib  libHarfBuzzSharp.so  libSkiaSharp.dylib  libSkiaSharp.so  WheelWizard
```
