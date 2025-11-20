From: "aciceri" <aciceri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: winboat
Date: Thu, 20 Nov 2025 14:39:34 +0000
Message-ID: <462513.c3558404749@nixpkgs.nixlore.dev>
In-Reply-To: <462513@nixpkgs.nixlore.dev>
References: <462513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/462513#issuecomment-3558404749
X-GitHub-Login: aciceri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Earlier today I've tried to bump it to the latest commit (I believe they are about to make a new release) and it built succesfully after a minor fix. However, when I start it, while I don't see any error, the opened window is grey and empty.
```diff
diff --git a/pkgs/by-name/wi/winboat/guest-server.nix b/pkgs/by-name/wi/winboat/guest-server.nix
index 15ae46e6ae44..8651c181da91 100644
--- a/pkgs/by-name/wi/winboat/guest-server.nix
+++ b/pkgs/by-name/wi/winboat/guest-server.nix
@@ -7,7 +7,7 @@ buildGoModule {
   inherit (winboat) version src;
   modRoot = "guest_server";
   pname = "winboat-guest-server";
-  vendorHash = "sha256-JglpTv1hkqxmcbD8xmG80Sukul5hzGyyANfe+GeKzQ4=";
+  vendorHash = "sha256-vpBvSaqbbJ8sHNMm299z/3Qb7FKMWbr62amtKT3acYk=";
 
   env = {
     GOOS = "windows";
diff --git a/pkgs/by-name/wi/winboat/package.nix b/pkgs/by-name/wi/winboat/package.nix
index 68c725210acc..c80ca9e94107 100644
--- a/pkgs/by-name/wi/winboat/package.nix
+++ b/pkgs/by-name/wi/winboat/package.nix
@@ -17,13 +17,13 @@
 }:
 buildNpmPackage (final: {
   pname = "winboat";
-  version = "0.8.7";
+  version = "unstable-2025-11-14";
 
   src = fetchFromGitHub {
     owner = "TibixDev";
     repo = "winboat";
-    tag = "v${final.version}";
-    hash = "sha256-30WzvdY8Zn4CAj76bbC0bevuTeOSfDo40FPWof/39Es=";
+    rev = "d87895336447ce88710fcf0e27c73757a4a45f56";
+    hash = "sha256-BfMm1Bs0WvjR1hISQnI3+V1/yn663CvpUG+H+kZar5w=";
   };
 
   postPatch = ''
@@ -40,7 +40,7 @@ buildNpmPackage (final: {
   buildInputs = [ udev ];
 
   env.ELECTRON_SKIP_BINARY_DOWNLOAD = 1;
-  npmDepsHash = "sha256-nW+cGX4Y0Ndn1ubo4U3n8ZrjM5NkxIt4epB0AghPrNQ=";
+  npmDepsHash = "sha256-mPqDgUp+sWua4Q0KecJ/hoiW6WtBfNu30bi2m8oFHWg=";
   nodejs = nodejs_24;
   makeCacheWritable = true;
 
@@ -72,7 +72,7 @@ buildNpmPackage (final: {
     cp -r dist/linux-unpacked/resources $out/share/winboat/resources
 
     # install winboat icon
-    install -Dm444 icons/icon.png $out/share/icons/hicolor/256x256/apps/winboat.png
+    install -Dm444 icons/winboat_logo.svg $out/share/icons/hicolor/scalable/apps/winboat.svg
 
     # copy the the winboat-guest-server executable and generate the zip
     cp ${lib.getExe final.guest-server} $out/share/winboat/resources/guest_server/winboat_guest_server.exe

```
