From: "Kalkaro" <Kalkaro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] discord: fix H.264 stream decoding on Linux
Date: Fri, 30 Oct 2026 19:28:10 +0000
Message-ID: <581099.patch.c894d03002a6@nixpkgs.nixlore.dev>
In-Reply-To: <581099@nixpkgs.nixlore.dev>
References: <581099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581099/commits/c894d03002a67de07674a3b01d1acf9241e83cf1
X-GitHub-Login: Kalkaro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

discord_desktop_core hardcodes libopenh264-2.5.1-linux64.7.so as the
OpenH264 library path passed to the voice engine, while the web client
downloads libopenh264-2.7.0-linux64.8.so and removes every other file
from the openh264 asset cache on startup. Since the modules are pinned
in the store, the requested file never exists, the H.264 decoder fails
to initialize (avcodec_open2 error -1313558101), and streams load
forever while audio keeps working.

Rewrite the file name in core.asar to the one the client actually
downloads. Both names have the same length, so asar offsets are
unaffected.

Assisted-by: Cursor (Claude Opus 5.5)
---
 pkgs/by-name/di/discord/linux.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/di/discord/linux.nix b/pkgs/by-name/di/discord/linux.nix
index 4a57cf4f4d96..73aecf0fb277 100644
--- a/pkgs/by-name/di/discord/linux.nix
+++ b/pkgs/by-name/di/discord/linux.nix
@@ -225,6 +225,11 @@ stdenv.mkDerivation (finalAttrs: {
 
     mkdir -p $out/opt/${binaryName}/modules/discord_krisp/KMS/logs
 
+    # The web client only keeps OpenH264 2.7.0; names must stay the same length
+    grep -qF libopenh264-2.5.1-linux64.7.so $out/opt/${binaryName}/modules/discord_desktop_core/core.asar
+    sed -i 's/libopenh264-2\.5\.1-linux64\.7\.so/libopenh264-2.7.0-linux64.8.so/g' \
+      $out/opt/${binaryName}/modules/discord_desktop_core/core.asar
+
     # Chromium 148 multiplies Plasma's GTK DPI scale by the native Wayland surface
     # scale, which makes the UI too large. See #551645
     wrapProgramShell $out/opt/${binaryName}/${binaryName} \
