From: "C0D3 M4513R" <28912031+C0D3-M4513R@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] bitfocus-companion: add alsa-lib to wrapper
Date: Mon, 23 Nov 2026 00:17:21 +0000
Message-ID: <591916.patch.7d2e3d18d922@nixpkgs.nixlore.dev>
In-Reply-To: <591916@nixpkgs.nixlore.dev>
References: <591916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591916/commits/7d2e3d18d922b50599650fd848a8dc261d5e4742
X-GitHub-Login: C0D3-M4513R
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alsa-lib (or more specifically `libasound.so.2`) is needed for some modules to work correctly.
For example the `MIDI` module at `1.1.1` requires it or otherwise fails without it.
I have already spoken to the developer and he added some more logging: https://github.com/bitfocus/companion-surface-midi/commit/3403ad9167c3ae62256899195fbc1ad66d4aa1c8

Assisted-by: OpenCode (opencode/beam-free)
---
 pkgs/by-name/bi/bitfocus-companion/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/bi/bitfocus-companion/package.nix b/pkgs/by-name/bi/bitfocus-companion/package.nix
index 09f6c4a2f696..ccb08c95b5e3 100644
--- a/pkgs/by-name/bi/bitfocus-companion/package.nix
+++ b/pkgs/by-name/bi/bitfocus-companion/package.nix
@@ -9,6 +9,7 @@
   udev,
   yarn-berry_4,
   libusb1,
+  alsa-lib,
   electron,
   makeWrapper,
   nix-update-script,
@@ -86,6 +87,7 @@ stdenv.mkDerivation rec {
 
   buildInputs = [
     libusb1
+    alsa-lib
     nodejs_26
     electron
     udev
@@ -148,6 +150,7 @@ stdenv.mkDerivation rec {
         lib.makeLibraryPath [
           libusb1
           udev
+          alsa-lib
         ]
       }" \
       --set NODE_PATH $out/share/bitfocus-companion/node_modules
