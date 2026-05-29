From: "Gavin John" <gavinnjohn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/gpgsmartcards: adopt, massively simplify
Date: Fri, 29 May 2026 08:37:26 +0000
Message-ID: <525479.patch.42bf7e757da8@nixpkgs.nixlore.dev>
In-Reply-To: <525479@nixpkgs.nixlore.dev>
References: <525479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525479/commits/42bf7e757da849de8325e1e6fe58e127ca20be06
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/hardware/gpgsmartcards.nix | 29 ++++--------------------
 1 file changed, 5 insertions(+), 24 deletions(-)

diff --git a/nixos/modules/hardware/gpgsmartcards.nix b/nixos/modules/hardware/gpgsmartcards.nix
index 6b15cc50068e..239e37d1c2c1 100644
--- a/nixos/modules/hardware/gpgsmartcards.nix
+++ b/nixos/modules/hardware/gpgsmartcards.nix
@@ -5,37 +5,18 @@
   ...
 }:
 let
-  # gnupg's manual describes how to setup ccid udev rules:
-  #   https://www.gnupg.org/howtos/card-howto/en/ch02s03.html
-  # gnupg folks advised me (https://dev.gnupg.org/T5409) to look at debian's rules:
-  # https://salsa.debian.org/debian/gnupg2/-/blob/debian/main/debian/scdaemon.udev
-
-  # the latest rev of the entire debian gnupg2 repo as of 2021-04-28
-  # the scdaemon.udev file was last committed on 2021-01-05 (7817a03):
-  scdaemonUdevRev = "01898735a015541e3ffb43c7245ac1e612f40836";
-
-  scdaemonRules = pkgs.fetchurl {
-    url = "https://salsa.debian.org/debian/gnupg2/-/raw/${scdaemonUdevRev}/debian/scdaemon.udev";
-    sha256 = "08v0vp6950bz7galvc92zdss89y9vcwbinmbfcdldy8x72w6rqr3";
-  };
-
-  # per debian's udev deb hook (https://man7.org/linux/man-pages/man1/dh_installudev.1.html)
-  destination = "60-scdaemon.rules";
-
-  scdaemonUdevRulesPkg = pkgs.runCommand "scdaemon-udev-rules" { } ''
-    loc="$out/lib/udev/rules.d/"
-    mkdir -p "''${loc}"
-    cp "${scdaemonRules}" "''${loc}/${destination}"
-  '';
-
   cfg = config.hardware.gpgSmartcards;
 in
 {
   options.hardware.gpgSmartcards = {
     enable = lib.mkEnableOption "udev rules for gnupg smart cards";
+
+    package = lib.mkPackageOption pkgs "scdaemon-udev-rules-debian" { };
   };
 
   config = lib.mkIf cfg.enable {
-    services.udev.packages = [ scdaemonUdevRulesPkg ];
+    services.udev.packages = [ cfg.package ];
   };
+
+  meta.maintainers = with lib.maintainers; [ pandapip1 ];
 }
