From: "kylerisse" <kylerisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openrct2: 0.5.4 -> 0.5.5
Date: Fri, 11 Sep 2026 23:44:20 +0000
Message-ID: <562340.c5641901815@nixpkgs.nixlore.dev>
In-Reply-To: <562340@nixpkgs.nixlore.dev>
References: <562340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562340#issuecomment-5641901815
X-GitHub-Login: kylerisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@schrobingus looks like this bump broke Darwin. They appear to be switching from Pascal to Camel case upstream for 2 lines that we're patching... https://github.com/OpenRCT2/OpenRCT2/commit/e103cb11bb7e116bbd48d7bf01c7a8163391b148

Pulled your branch and modified the 2 characters
```
diff --git a/pkgs/by-name/op/openrct2/package.nix b/pkgs/by-name/op/openrct2/package.nix
index 6ceec0a99ae6..a814b0a15a32 100644
--- a/pkgs/by-name/op/openrct2/package.nix
+++ b/pkgs/by-name/op/openrct2/package.nix
@@ -171,8 +171,8 @@ stdenv.mkDerivation (finalAttrs: {
     # sdl2-compat is the default for SDL2 in Nixpkgs, which has issues on Darwin.
     # Set OpenGL as the default renderer in Darwin to bypass them.
     substituteInPlace src/openrct2/config/Config.cpp \
-        --replace-fail 'DrawingEngine::SoftwareWithHardwareDisplay, Enum_DrawingEngine)' \
-                       'DrawingEngine::OpenGL, Enum_DrawingEngine)'
+        --replace-fail 'DrawingEngine::softwareWithHardwareDisplay, Enum_DrawingEngine)' \
+                       'DrawingEngine::openGL, Enum_DrawingEngine)'

     # Wrapping with --rct*-data-path will not work on Darwin for OpenRCT2.app.
     # This simply sets that data path as the default in source, if defined.
```

seems part of a bigger coding style effort on their side https://github.com/OpenRCT2/OpenRCT2/pull/26876. 

Now it builds, I just don't have rights to push to the source repo.
