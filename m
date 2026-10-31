From: "4evy" <git@evy.pink>
To: nixpkgs@nixlore.dev
Subject: [PATCH 9/9] discord: remove obsolete OpenH264 workaround
Date: Sat, 31 Oct 2026 17:32:42 +0000
Message-ID: <581475.patch.156fdb5cc587@nixpkgs.nixlore.dev>
In-Reply-To: <581475@nixpkgs.nixlore.dev>
References: <581475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581475/commits/156fdb5cc58703c0ab7e954c799a31b9599d9c19
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/di/discord/linux.nix | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/pkgs/by-name/di/discord/linux.nix b/pkgs/by-name/di/discord/linux.nix
index 73aecf0fb277..4a57cf4f4d96 100644
--- a/pkgs/by-name/di/discord/linux.nix
+++ b/pkgs/by-name/di/discord/linux.nix
@@ -225,11 +225,6 @@ stdenv.mkDerivation (finalAttrs: {
 
     mkdir -p $out/opt/${binaryName}/modules/discord_krisp/KMS/logs
 
-    # The web client only keeps OpenH264 2.7.0; names must stay the same length
-    grep -qF libopenh264-2.5.1-linux64.7.so $out/opt/${binaryName}/modules/discord_desktop_core/core.asar
-    sed -i 's/libopenh264-2\.5\.1-linux64\.7\.so/libopenh264-2.7.0-linux64.8.so/g' \
-      $out/opt/${binaryName}/modules/discord_desktop_core/core.asar
-
     # Chromium 148 multiplies Plasma's GTK DPI scale by the native Wayland surface
     # scale, which makes the UI too large. See #551645
     wrapProgramShell $out/opt/${binaryName}/${binaryName} \
