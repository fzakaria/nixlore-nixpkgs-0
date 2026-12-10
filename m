From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ppsspp: 1.20.4 -> 2.0
Date: Thu, 10 Dec 2026 04:03:23 +0000
Message-ID: <600103.c7574587602@nixpkgs.nixlore.dev>
In-Reply-To: <600103@nixpkgs.nixlore.dev>
References: <600103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600103#issuecomment-7574587602
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261210040323.syJZ_MQqaHYbnULTomcJzRrzV8vCeR8AGvjYvN3oWAY@z>

I did some testing and here are some suggested changes:

- we need curl to enable HTTPS (otherwise the store and RetroAchievements fall back to plain HTTP, including the login)
- there's a tiny typo in the wrapper
- ffmpeg patch can go because it is not needed anymore, and ~without it system ffmpeg builds. It built with the default ffmpeg (9.0.2) too, but I'd keep 6 and only switch to a newer one after properly testing it.~ Edit: it builds, but fails upstream test suite. I will investigate, but as-is it is not 100% compatible and upstream knows it.
- `rev` -> `tag`

Regarding ppsspp-qt, I'd suggest using a throw since the Qt frontend was removed upstream and pointing ppsspp-qt at the SDL build silently changes what Qt users get. But that's an optional nit.

Diff for the suggested changes
```diff
diff --git a/pkgs/by-name/pp/ppsspp/fix-ffmpeg-6.patch b/pkgs/by-name/pp/ppsspp/fix-ffmpeg-6.patch
deleted file mode 100644
index fb7f41621539..000000000000
diff --git a/pkgs/by-name/pp/ppsspp/package.nix b/pkgs/by-name/pp/ppsspp/package.nix
index 61a8f6d9df68..4127e31a3efa 100644
--- a/pkgs/by-name/pp/ppsspp/package.nix
+++ b/pkgs/by-name/pp/ppsspp/package.nix
@@ -4,6 +4,7 @@
   fetchFromGitHub,
   cmake,
   copyDesktopItems,
+  curl,
   ffmpeg_6,
   fontconfig,
   fribidi,
@@ -33,17 +34,13 @@ stdenv.mkDerivation (finalAttrs: {
   src = fetchFromGitHub {
     owner = "hrydgard";
     repo = "ppsspp";
-    rev = "v${finalAttrs.version}";
+    tag = "v${finalAttrs.version}";
     fetchSubmodules = true;
     hash = "sha256-xRaFRH1BvMO3gMxl6u0Baa0wDX4CUI2L+XsWSmB8oTE=";
   };
 
-  patches = lib.optionals useSystemFfmpeg [
-    ./fix-ffmpeg-6.patch
-  ];
-
   postPatch = ''
-    substituteInPlace git-version.cmake --replace-fail unknown ${finalAttrs.src.rev}
+    substituteInPlace git-version.cmake --replace-fail unknown ${finalAttrs.src.tag}
     substituteInPlace UI/NativeApp.cpp --replace-fail /usr/share $out/share
   '';
 
@@ -56,6 +53,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   buildInputs = [
+    curl
     fontconfig
     fribidi
     glew
@@ -107,8 +105,11 @@ stdenv.mkDerivation (finalAttrs: {
     mv assets $out/share/ppsspp
     mv ../icons/hicolor $out/share/icons
     makeWrapper $out/share/ppsspp/bin/PPSSPPSDL $out/bin/ppsspp --prefix LD_LIBRARY_PATH : ${
-      lib.makeLibraryPath [ vulkan-loader ]
-    }''';
+      lib.makeLibraryPath [
+        curl
+        vulkan-loader
+      ]
+    }
 
     runHook postInstall
   '';
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index d3a843987d93..5caafb5a48e3 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -2342,7 +2342,7 @@ mapAliases {
   powerdns = throw "'powerdns' has been renamed to/replaced by 'pdns'"; # Converted to throw 2025-10-27
   powwow = throw "'powwow' has been removed, since it's unmaintained since 2021 and doesn't build with glibc 2.42"; # Added 2025-09-28
   pplatex = throw "'pplatex' has been removed as it is unmaintained and depends on pcre, which is deprecated"; # Added 2026-09-17
-  ppsspp-qt = ppsspp; # Added 2026-12-10
+  ppsspp-qt = throw "'ppsspp-qt' has been removed, as upstream dropped the Qt frontend in 2.0. Use 'ppsspp' instead"; # Added 2026-12-10
   ppsspp-sdl = ppsspp; # Added 2026-12-10
   ppsspp-sdl-wayland = ppsspp; # Added 2026-12-10
   pqos-wrapper = throw "'pqos-wrapper' has been removed, since it's unmaintained since 2022 and archived upstream"; # Added 2026-05-13
```
