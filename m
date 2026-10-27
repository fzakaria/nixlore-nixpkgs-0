From: "cinereal" <cinereal@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 43/43] dolphin-emu: install AppStream metainfo
Date: Tue, 27 Oct 2026 09:20:05 +0000
Message-ID: <579597.patch.8c0ca162e806@nixpkgs.nixlore.dev>
In-Reply-To: <579597@nixpkgs.nixlore.dev>
References: <579597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579597/commits/8c0ca162e80694a5869efbf58d83c5b54d540bd3
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude:claude-opus-5-5
---
 pkgs/by-name/do/dolphin-emu/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/do/dolphin-emu/package.nix b/pkgs/by-name/do/dolphin-emu/package.nix
index dfa83e297d70..d895df7bb62e 100644
--- a/pkgs/by-name/do/dolphin-emu/package.nix
+++ b/pkgs/by-name/do/dolphin-emu/package.nix
@@ -167,6 +167,10 @@ stdenv.mkDerivation (finalAttrs: {
   postInstall =
     lib.optionalString stdenv.hostPlatform.isLinux ''
       install -Dm644 $src/Data/51-usb-device.rules $out/etc/udev/rules.d/51-usb-device.rules
+      install -Dm644 -t $out/share/metainfo Flatpak/org.DolphinEmu.dolphin-emu.metainfo.xml
+      # remove the generated release, which has the SOURCE_DATE_EPOCH date
+      substituteInPlace $out/share/metainfo/org.DolphinEmu.dolphin-emu.metainfo.xml \
+        --replace-fail '<release version="${finalAttrs.version}" date="1980-01-01"/>' ""
     ''
     + lib.optionalString stdenv.hostPlatform.isDarwin ''
       # Only gets installed automatically if the standalone executable is used
