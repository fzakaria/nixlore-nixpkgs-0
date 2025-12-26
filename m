From: "Ahurac" <ahurac@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dragonfly-reverb: include CLAP and VST3 plugin in derivation output
Date: Fri, 26 Dec 2025 16:16:38 +0000
Message-ID: <474373.patch.afbc2317ee89@nixpkgs.nixlore.dev>
In-Reply-To: <474373@nixpkgs.nixlore.dev>
References: <474373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474373/commits/afbc2317ee899a785f0e06353ab93262031ce498
X-GitHub-Login: AhuracMusic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dr/dragonfly-reverb/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/dr/dragonfly-reverb/package.nix b/pkgs/by-name/dr/dragonfly-reverb/package.nix
index f1d9c6bb9f10..305854d58ad9 100644
--- a/pkgs/by-name/dr/dragonfly-reverb/package.nix
+++ b/pkgs/by-name/dr/dragonfly-reverb/package.nix
@@ -36,10 +36,14 @@ stdenv.mkDerivation rec {
     mkdir -p $out/bin
     mkdir -p $out/lib/lv2/
     mkdir -p $out/lib/vst/
+    mkdir -p $out/lib/vst3/
+    mkdir -p $out/lib/clap/
     cd bin
     for bin in DragonflyEarlyReflections DragonflyPlateReverb DragonflyHallReverb DragonflyRoomReverb; do
       cp -a $bin        $out/bin/
       cp -a $bin-vst.so $out/lib/vst/
+      cp -a $bin.vst3   $out/lib/vst3/
+      cp -a $bin.clap   $out/lib/clap/
       cp -a $bin.lv2/   $out/lib/lv2/ ;
     done
     runHook postInstall
