From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: famistudio: crash on trying to open a file
Date: Mon, 12 Jan 2026 05:31:16 +0000
Message-ID: <479233.c3736946868@nixpkgs.nixlore.dev>
In-Reply-To: <479233@nixpkgs.nixlore.dev>
References: <479233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/479233#issuecomment-3736946868
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm… The dialogue works on my desktop (Pantheon DE), and in a VM test the program segfaults due to the limited sound setup…

Could you try this? It should add at least some basic schemas to the executable's environment. I see no functional difference on my end (still works), but maybe that's already enough.

```diff
diff --git a/pkgs/by-name/fa/famistudio/package.nix b/pkgs/by-name/fa/famistudio/package.nix
index 7c690004cc4d..53d369c37881 100644
--- a/pkgs/by-name/fa/famistudio/package.nix
+++ b/pkgs/by-name/fa/famistudio/package.nix
@@ -14,6 +14,7 @@
   openal,
   portaudio,
   rtmidi,
+  wrapGAppsHook3,
   _experimental-update-script-combinators,
   gitUpdater,
 }:
@@ -133,11 +134,17 @@ buildDotnetModule (finalAttrs: {
   nugetDeps = ./deps.json;
   dotnet-sdk = dotnetCorePackages.sdk_8_0;
 
+  nativeBuildInputs = [
+    wrapGAppsHook3
+  ];
+
   runtimeDeps = lib.optionals stdenvNoCC.hostPlatform.isLinux [
     gtk3
     libglvnd
   ];
 
+  dontWrapGApps = true;
+
   executables = [ "FamiStudio" ];
 
   postInstall = ''
@@ -150,7 +157,8 @@ buildDotnetModule (finalAttrs: {
   postFixup = ''
     # FFMpeg looked up from PATH
     wrapProgram $out/bin/FamiStudio \
-      --prefix PATH : ${lib.makeBinPath [ ffmpeg ]}
+      --prefix PATH : ${lib.makeBinPath [ ffmpeg ]} \
+      ''${gappsWrapperArgs[@]}
   '';
 
   passthru.updateScript = _experimental-update-script-combinators.sequence [
```

If not, then I'll try to look abit deeper into this…
