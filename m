From: "fdeitylink" <11952260+fdeitylink@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/iso-image: copy hidden files in copytoram
Date: Sun, 22 Nov 2026 04:25:37 +0000
Message-ID: <591582.patch.357f6813e17a@nixpkgs.nixlore.dev>
In-Reply-To: <591582@nixpkgs.nixlore.dev>
References: <591582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591582/commits/357f6813e17a01a819871ee35690d0ff5a8baeb3
X-GitHub-Login: fdeitylink
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/installer/cd-dvd/iso-image.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/installer/cd-dvd/iso-image.nix b/nixos/modules/installer/cd-dvd/iso-image.nix
index bee44b39319e..469d2e626dd8 100644
--- a/nixos/modules/installer/cd-dvd/iso-image.nix
+++ b/nixos/modules/installer/cd-dvd/iso-image.nix
@@ -919,7 +919,7 @@ in
           mount --bind --make-private /sysroot/iso /tmp-iso
           umount /sysroot/iso
           mount -t tmpfs -o size="$fsSize" tmpfs /sysroot/iso
-          cp -r /tmp-iso/* /sysroot/iso/
+          cp -r /tmp-iso/. /sysroot/iso/
           umount /tmp-iso
           rm -r /tmp-iso
         '';
