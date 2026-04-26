From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] opentabletdriver: fix wrapping the GUI binary with GTK stuff
Date: Sun, 26 Apr 2026 10:38:42 +0000
Message-ID: <513664.patch.da9b29a32199@nixpkgs.nixlore.dev>
In-Reply-To: <513664@nixpkgs.nixlore.dev>
References: <513664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513664/commits/da9b29a32199a28656e485f45b244476c3bef6b2
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Previously when removing the wrapper hook, nothing changed in the
output, it had no effect.
I'm not sure if it's required to wrap it for dotnet since it didn't
cause any issues, but since it's a GTK app let's do it anyways.
---
 pkgs/by-name/op/opentabletdriver/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/op/opentabletdriver/package.nix b/pkgs/by-name/op/opentabletdriver/package.nix
index cd86dfccd78f..b7a13d765b9b 100644
--- a/pkgs/by-name/op/opentabletdriver/package.nix
+++ b/pkgs/by-name/op/opentabletdriver/package.nix
@@ -91,6 +91,8 @@ buildDotnetModule (finalAttrs: {
       --replace-fail '/usr/bin/env rm' '${lib.getExe' coreutils "rm"}'
   '';
 
+  dontWrapGApps = true;
+
   postFixup = ''
     # Give a more "*nix" name to the binaries
     mv $out/bin/OpenTabletDriver.Console $out/bin/otd
@@ -102,6 +104,9 @@ buildDotnetModule (finalAttrs: {
     # Generate udev rules from source
     mkdir -p $out/lib/udev/rules.d
     ./generate-rules.sh > $out/lib/udev/rules.d/70-opentabletdriver.rules
+
+    wrapProgram $out/bin/otd-gui \
+      "''${gappsWrapperArgs[@]}"
   '';
 
   desktopItems = [
