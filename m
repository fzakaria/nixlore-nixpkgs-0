From: "Nikita Rudenko" <rudenkornk@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/tests/ibus: check that custom XKB engines are registered
Date: Wed, 09 Dec 2026 22:45:02 +0000
Message-ID: <600069.patch.f24fde2e6f69@nixpkgs.nixlore.dev>
In-Reply-To: <600069@nixpkgs.nixlore.dev>
References: <600069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600069/commits/f24fde2e6f696464c7a45c2564ed870650ae27de
X-GitHub-Login: rudenkornk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/installed-tests/ibus.nix | 18 ++++++++++++++++--
 1 file changed, 16 insertions(+), 2 deletions(-)

diff --git a/nixos/tests/installed-tests/ibus.nix b/nixos/tests/installed-tests/ibus.nix
index 8cae29112f98..5669f3cb64cb 100644
--- a/nixos/tests/installed-tests/ibus.nix
+++ b/nixos/tests/installed-tests/ibus.nix
@@ -3,18 +3,32 @@
 makeInstalledTest {
   tested = pkgs.ibus;
 
-  testConfig = {
+  testConfig = { config, ... }: {
     i18n.supportedLocales = [ "all" ];
     i18n.inputMethod = {
       enable = true;
       type = "ibus";
     };
+    services.xserver.xkb.extraLayouts.test-layout = {
+      description = "IBus test layout";
+      languages = [ "eng" ];
+      symbolsFile = pkgs.writeText "test-layout" ''
+        xkb_symbols "basic" { include "us(basic)" };
+      '';
+    };
     systemd.user.services.ibus-daemon = {
-      serviceConfig.ExecStart = "${pkgs.ibus}/bin/ibus-daemon --xim --verbose";
+      serviceConfig.ExecStart = "${config.i18n.inputMethod.package}/bin/ibus-daemon --xim --verbose";
       wantedBy = [ "graphical-session.target" ];
       partOf = [ "graphical-session.target" ];
     };
   };
 
+  preTestScript = ''
+    with subtest("IBus registers custom and stock XKB engines"):
+        engines = machine.wait_until_succeeds("ibus list-engine --name-only").splitlines()
+        assert "xkb:test-layout::eng" in engines
+        assert "xkb:us::eng" in engines
+  '';
+
   withX11 = true;
 }
