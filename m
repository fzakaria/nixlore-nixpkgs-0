From: "Gavin John" <gavinnjohn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/11] pulseaudio: skip most compilation when libOnly
Date: Tue, 29 Sep 2026 02:58:15 +0000
Message-ID: <568091.patch.90a0be63d96c@nixpkgs.nixlore.dev>
In-Reply-To: <568091@nixpkgs.nixlore.dev>
References: <568091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568091/commits/90a0be63d96c8990fa8e5a84bb7807a60c91566a
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 68e19d84c5fa14f2cec9148bad49beea0935fc63)
---
 pkgs/by-name/pu/pulseaudio/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/pu/pulseaudio/package.nix b/pkgs/by-name/pu/pulseaudio/package.nix
index 0624e05f164d..cd0c87fcccff 100644
--- a/pkgs/by-name/pu/pulseaudio/package.nix
+++ b/pkgs/by-name/pu/pulseaudio/package.nix
@@ -201,6 +201,7 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.mesonEnable "bluez5" (!libOnly && bluetoothSupport))
     # advanced bluetooth audio codecs are provided by gstreamer
     (lib.mesonEnable "bluez5-gstreamer" (!libOnly && bluetoothSupport && advancedBluetoothCodecs))
+    (lib.mesonBool "daemon" (!libOnly))
     (lib.mesonOption "database" "simple")
     (lib.mesonBool "doxygen" false)
     (lib.mesonEnable "elogind" false)
