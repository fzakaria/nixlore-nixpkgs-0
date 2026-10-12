From: "Will Fancher" <elvishjerricco@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/61] initrd-secrets: Use params from initialRamdisk in config
Date: Mon, 12 Oct 2026 01:05:09 +0000
Message-ID: <573038.patch.8df9bc244e8f@nixpkgs.nixlore.dev>
In-Reply-To: <573038@nixpkgs.nixlore.dev>
References: <573038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573038/commits/8df9bc244e8fe696938f1eb5bac35dbabe0331b9
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/system/boot/stage-1.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/system/boot/stage-1.nix b/nixos/modules/system/boot/stage-1.nix
index 418f25bf69df..62f3923d1187 100644
--- a/nixos/modules/system/boot/stage-1.nix
+++ b/nixos/modules/system/boot/stage-1.nix
@@ -440,7 +440,7 @@ let
   # Script to add secret files to the initrd at bootloader update time
   initialRamdiskSecretAppender =
     let
-      compressorExe = initialRamdisk.compressorExecutableFunction pkgs;
+      compressorExe = config.system.build.initialRamdisk.compressorExecutableFunction pkgs;
     in
     pkgs.writeScriptBin "append-initrd-secrets" ''
       #!${pkgs.bash}/bin/bash -e
@@ -487,7 +487,7 @@ let
 
       # mindepth 1 so that we don't change the mode of /
       (cd "$tmp" && find . -mindepth 1 | xargs touch -amt 197001010000 && find . -mindepth 1 -print0 | sort -z | cpio --quiet -o -H newc -R +0:+0 --reproducible --null) | \
-        ${compressorExe} ${lib.escapeShellArgs initialRamdisk.compressorArgs} >> "$1"
+        ${compressorExe} ${lib.escapeShellArgs config.system.build.initialRamdisk.compressorArgs} >> "$1"
     '';
 
 in
