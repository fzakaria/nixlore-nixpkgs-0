From: "Alexander Johansen" <alex@alejoh.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] ntrviewer-hr: add shaders
Date: Sat, 06 Sep 2025 23:57:04 +0000
Message-ID: <440787.patch.79776597f666@nixpkgs.nixlore.dev>
In-Reply-To: <440787@nixpkgs.nixlore.dev>
References: <440787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440787/commits/79776597f666caf4988606c48f8f01f829750ae8
X-GitHub-Login: alejoheu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nt/ntrviewer-hr/package.nix | 50 ++++++++++++++++++------
 1 file changed, 38 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/nt/ntrviewer-hr/package.nix b/pkgs/by-name/nt/ntrviewer-hr/package.nix
index dda95f50f97c..7189ede9e540 100644
--- a/pkgs/by-name/nt/ntrviewer-hr/package.nix
+++ b/pkgs/by-name/nt/ntrviewer-hr/package.nix
@@ -15,31 +15,46 @@
   libunwind,
   shaderc,
   nasm,
+  libretro-shaders-slang,
 }:
+let
+  slang_shader_location = "${libretro-shaders-slang}/share/libretro/shaders/shaders_slang";
+  version = "0.3.5.6";
+  srcs = {
+    src = fetchFromGitHub {
+      owner = "xzn";
+      repo = "ntrviewer-hr";
+      tag = "v${version}";
+      sha256 = "0ir9q3j84gnbn7fiwmx9mrnhpl82gxplhqni2q7cf6y9i1mqm1wb";
+    };
 
+    gitAnime4k = fetchFromGitHub {
+      owner = "bloc97";
+      repo = "Anime4K";
+      rev = "7684e9586f8dcc738af08a1cdceb024cc184f426";
+      sha256 = "sha256-F5/n/KmJ7iOiI0qcpwX6q8zvF4ACv6zcJTOxcAv6HSE=";
+    };
+  };
+in
 stdenv.mkDerivation (finalAttrs: {
   pname = "ntrviewer-hr";
-  version = "0.3.5.6";
+  version = "${version}";
 
-  src = fetchFromGitHub {
-    owner = "xzn";
-    repo = "ntrviewer-hr";
-    tag = "v${finalAttrs.version}";
-    sha256 = "0ir9q3j84gnbn7fiwmx9mrnhpl82gxplhqni2q7cf6y9i1mqm1wb";
-  };
+  src = srcs.src;
 
   buildInputs = [
     sdl3
+    libplacebo
+    librashader
+    shaderc
+    lcms
+    libunwind
+    libretro-shaders-slang
   ];
 
   nativeBuildInputs = [
-    libplacebo
     vulkan-headers
-    librashader
     pkg-config
-    lcms
-    libunwind
-    shaderc
     nasm
   ];
 
@@ -49,8 +64,19 @@ stdenv.mkDerivation (finalAttrs: {
 
   installPhase = ''
     runHook preInstall
+    ls -la
     mkdir -p $out/bin
     install -m755 ntrviewer $out/bin/ntrviewer
+    cp rashader.json $out/bin
+    cp placebo.json $out/bin
+    mkdir -p $out/bin/placebo-shaders/Anime4K
+    cp -R ${srcs.gitAnime4k}/glsl/* "$out/bin/placebo-shaders/Anime4K/"
+    mkdir -p $out/bin/slang-shaders
+    cp -R ${slang_shader_location}/anti-aliasing $out/bin/slang-shaders/
+    cp -R ${slang_shader_location}/edge-smoothing $out/bin/slang-shaders/
+    cp -R ${slang_shader_location}/interpolation $out/bin/slang-shaders/
+    cp -R ${slang_shader_location}/pixel-art-scaling $out/bin/slang-shaders/
+    cp -R ${slang_shader_location}/stock.slang $out/bin/slang-shaders/
     runHook postInstall
   '';
 
