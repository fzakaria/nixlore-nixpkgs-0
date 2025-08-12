From: "Michaili K" <git@michaili.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] libtas: Fix movie encode failing to capture audio
Date: Tue, 12 Aug 2025 15:36:42 +0000
Message-ID: <433123.patch.4c90a4483206@nixpkgs.nixlore.dev>
In-Reply-To: <433123@nixpkgs.nixlore.dev>
References: <433123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433123/commits/4c90a4483206cc09d5ea11eb44448689e9c9ab0f
X-GitHub-Login: MichailiK
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

libTAS requires libswresample to capture & encode audio of an application. Otherwise, the end result would be a silent recording.
---
 pkgs/by-name/li/libtas/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/li/libtas/package.nix b/pkgs/by-name/li/libtas/package.nix
index bf2ec36e9cf9..2394665fef29 100644
--- a/pkgs/by-name/li/libtas/package.nix
+++ b/pkgs/by-name/li/libtas/package.nix
@@ -70,6 +70,7 @@ stdenv.mkDerivation (finalAttrs: {
       --suffix LD_LIBRARY_PATH : ${
         lib.makeLibraryPath [
           xorg.libXi
+          ffmpeg.lib
         ]
       } \
       --set-default LIBTAS_SO_PATH $out/lib/libtas.so
