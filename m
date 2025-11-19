From: "Felix Singer" <felixsinger@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] dediprog-sf100: Grant seat sessions access to device in udev rules
Date: Wed, 19 Nov 2025 08:10:50 +0000
Message-ID: <463118.patch.44c616f977b6@nixpkgs.nixlore.dev>
In-Reply-To: <463118@nixpkgs.nixlore.dev>
References: <463118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463118/commits/44c616f977b697131a82c733045534146c746ec4
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

By adding the `uaccess` tag, udev grants access to the device to seat
sessions.

Signed-off-by: Felix Singer <felixsinger@posteo.net>
---
 pkgs/by-name/de/dediprog-sf100/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/de/dediprog-sf100/package.nix b/pkgs/by-name/de/dediprog-sf100/package.nix
index 300e4ac8b126..957f2110e93a 100644
--- a/pkgs/by-name/de/dediprog-sf100/package.nix
+++ b/pkgs/by-name/de/dediprog-sf100/package.nix
@@ -29,7 +29,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   doInstallCheck = true;
   udevRules = pkgs.writeText "dediprog.rules" ''
-    ACTION=="add", SUBSYSTEM=="usb", ATTRS{idVendor}=="0483", ATTRS{idProduct}=="dada", MODE="660", GROUP="plugdev"
+    ACTION=="add", SUBSYSTEM=="usb", ATTRS{idVendor}=="0483", ATTRS{idProduct}=="dada", MODE="660", GROUP="plugdev", TAG+="uaccess"
   '';
 
   installPhase = ''
