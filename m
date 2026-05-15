From: =?utf-8?q?Anton=C3=ADn_=C5=98=C3=ADha?= <antonin.riha@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] voxtype: add which to runtime PATH
Date: Fri, 15 May 2026 15:09:52 +0000
Message-ID: <520520.patch.eca550bd1d35@nixpkgs.nixlore.dev>
In-Reply-To: <520520@nixpkgs.nixlore.dev>
References: <520520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520520/commits/eca550bd1d35fa796ce087c8e4fe359bee9a4940
X-GitHub-Login: anriha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

voxtype shells out to `which` at runtime to locate wl-copy, wtype,
xdotool and other helper binaries. Without `which` on PATH the binary
fails even though those tools are already added to PATH via
wrapProgram.
---
 pkgs/by-name/vo/voxtype/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/vo/voxtype/package.nix b/pkgs/by-name/vo/voxtype/package.nix
index 62084d779d78..e4d1dbdbd170 100644
--- a/pkgs/by-name/vo/voxtype/package.nix
+++ b/pkgs/by-name/vo/voxtype/package.nix
@@ -21,6 +21,7 @@
   pciutils,
   wl-clipboard,
   wtype,
+  which,
   xclip,
   xdotool,
 
@@ -131,6 +132,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
         (lib.makeBinPath (
           [
             libnotify
+            which
           ]
           ++ lib.optionals vulkanSupport [
             pciutils
