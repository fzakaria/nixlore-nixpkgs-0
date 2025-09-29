From: "Franz Pletz" <fpletz@fnordicwalking.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] obs-studio-plugins.waveform: fix build with obs-studio 32
Date: Mon, 29 Sep 2025 00:54:14 +0000
Message-ID: <447035.patch.90f3af7b7798@nixpkgs.nixlore.dev>
In-Reply-To: <447035@nixpkgs.nixlore.dev>
References: <447035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447035/commits/90f3af7b77986bc857d4ad2b127c121f1e3217e3
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../video/obs-studio/plugins/waveform/default.nix          | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/applications/video/obs-studio/plugins/waveform/default.nix b/pkgs/applications/video/obs-studio/plugins/waveform/default.nix
index 5439574f6421..00da28e8e36d 100644
--- a/pkgs/applications/video/obs-studio/plugins/waveform/default.nix
+++ b/pkgs/applications/video/obs-studio/plugins/waveform/default.nix
@@ -20,6 +20,13 @@ stdenv.mkDerivation rec {
     hash = "sha256-Bg1n1yV4JzNFEXFNayNa1exsSZhmRJ0RLHDjLWmqGZE=";
   };
 
+  postPatch = ''
+    substituteInPlace \
+      src/source.hpp src/source.cpp src/source_generic.cpp \
+      src/source_avx2.cpp src/source_avx.cpp \
+      --replace circlebuf deque
+  '';
+
   nativeBuildInputs = [
     cmake
     pkg-config
