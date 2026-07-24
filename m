From: "dfjay" <mail@dfjay.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] soundsource: use fetchzip
Date: Fri, 24 Jul 2026 16:40:15 +0000
Message-ID: <545291.patch.78db27d15def@nixpkgs.nixlore.dev>
In-Reply-To: <545291@nixpkgs.nixlore.dev>
References: <545291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545291/commits/78db27d15def8b4d9db682be1adfafbefb1fd981
X-GitHub-Login: dfjay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fetch and hash the unpacked bundle rather than the zip bytes, which removes
the unzip build input (NixOS/nixpkgs#498552) and survives archive.org
re-serving the same file with different container metadata - a change on their
end previously broke the fixed-output hash (NixOS/nixpkgs#463091).

Assisted-by: Claude Code (Claude Opus 4.8)
---
 pkgs/by-name/so/soundsource/package.nix | 13 +++++--------
 1 file changed, 5 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/so/soundsource/package.nix b/pkgs/by-name/so/soundsource/package.nix
index 1bc6301f1b15..7d6171fd00c3 100644
--- a/pkgs/by-name/so/soundsource/package.nix
+++ b/pkgs/by-name/so/soundsource/package.nix
@@ -1,27 +1,24 @@
 {
   lib,
   stdenvNoCC,
-  fetchurl,
-  unzip,
+  fetchzip,
 }:
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "soundsource";
   version = "6.1.0";
 
-  src = fetchurl {
+  src = fetchzip {
     url = "https://web.archive.org/web/20260724150017/https://cdn.rogueamoeba.com/soundsource/download/SoundSource.zip";
-    hash = "sha256-ZGyL4Ljeu7/Uz01jDtw42pJdrnJ0wYIVhRFHzfVrvtI=";
+    hash = "sha256-C7VvtREU7NA27N9VRQ+ktU6iTQL5wWGEND+3oG6jyII=";
   };
 
   dontUnpack = true;
 
-  nativeBuildInputs = [ unzip ];
-
   installPhase = ''
     runHook preInstall
 
-    mkdir -p "$out/Applications"
-    unzip -d "$out/Applications" $src
+    mkdir -p "$out/Applications/SoundSource.app"
+    cp -R $src/. "$out/Applications/SoundSource.app/"
 
     runHook postInstall
   '';
