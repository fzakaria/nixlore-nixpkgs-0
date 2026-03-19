From: =?utf-8?q?Kier=C3=A1n_Meinhardt?= <kieran.meinhardt@applicative.systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 25/82] nixos/test-driver: remove systemd dependency if no containers are configured
Date: Thu, 19 Mar 2026 06:10:33 +0000
Message-ID: <501226.patch.184674895eba@nixpkgs.nixlore.dev>
In-Reply-To: <501226@nixpkgs.nixlore.dev>
References: <501226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501226/commits/184674895eba0ff6929204696386424cffe1a24a
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/lib/test-driver/default.nix | 3 +++
 nixos/lib/testing/driver.nix      | 2 ++
 2 files changed, 5 insertions(+)

diff --git a/nixos/lib/test-driver/default.nix b/nixos/lib/test-driver/default.nix
index 13158d65de6b..72aa6b11bfe5 100644
--- a/nixos/lib/test-driver/default.nix
+++ b/nixos/lib/test-driver/default.nix
@@ -24,6 +24,7 @@
   util-linux,
   vde2,
 
+  enableNspawn ? false,
   enableOCR ? false,
   extraPythonPackages ? (_: [ ]),
 }:
@@ -55,6 +56,8 @@ buildPythonApplication {
     socat
     util-linux
     vde2
+  ]
+  ++ lib.optionals enableNspawn [
     systemd
   ]
   ++ lib.optionals enableOCR [
diff --git a/nixos/lib/testing/driver.nix b/nixos/lib/testing/driver.nix
index 864fc9058a95..63ad51147743 100644
--- a/nixos/lib/testing/driver.nix
+++ b/nixos/lib/testing/driver.nix
@@ -14,6 +14,8 @@ let
     qemu_pkg = config.qemu.package;
     imagemagick_light = hostPkgs.imagemagick_light.override { inherit (hostPkgs) libtiff; };
     tesseract4 = hostPkgs.tesseract4.override { enableLanguages = [ "eng" ]; };
+
+    enableNspawn = config.containers != { };
     # We want `pkgs.systemd`, *not* `python3Packages.system`.
     systemd = hostPkgs.systemd;
   };
