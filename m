From: "Sophie D" <commits@scd31.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] udev: handle hardwareScan=false correctly
Date: Thu, 08 Oct 2026 10:59:13 +0000
Message-ID: <571682.patch.5b9a9d9769d2@nixpkgs.nixlore.dev>
In-Reply-To: <571682@nixpkgs.nixlore.dev>
References: <571682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571682/commits/5b9a9d9769d2d682ea83f17d0659205ea67569ef
X-GitHub-Login: scd31
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/hardware/udev.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/hardware/udev.nix b/nixos/modules/services/hardware/udev.nix
index 65ac35d76db5..336050ec0ee9 100644
--- a/nixos/modules/services/hardware/udev.nix
+++ b/nixos/modules/services/hardware/udev.nix
@@ -166,7 +166,7 @@ let
         # udev's 80-drivers.rules file, which contains rules for
         # automatically calling modprobe.
         ${lib.optionalString (!config.boot.hardwareScan) ''
-          ln -s /dev/null $out/80-drivers.rules
+          ln -sf /dev/null $out/80-drivers.rules
         ''}
       '';
 
