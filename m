From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] nixos/tests/php-fpm: test opt-out option for socket activation
Date: Mon, 19 Jan 2026 04:25:35 +0000
Message-ID: <481526.patch.cb46e4b18645@nixpkgs.nixlore.dev>
In-Reply-To: <481526@nixpkgs.nixlore.dev>
References: <481526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481526/commits/cb46e4b186453ae3c8eaf412d49530fff3a362b7
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/php/fpm.nix | 24 ++++++++++++++++++++++--
 1 file changed, 22 insertions(+), 2 deletions(-)

diff --git a/nixos/tests/php/fpm.nix b/nixos/tests/php/fpm.nix
index 386655cfdad0..635e07a4feeb 100644
--- a/nixos/tests/php/fpm.nix
+++ b/nixos/tests/php/fpm.nix
@@ -58,6 +58,14 @@
           };
         };
       };
+
+      specialisation.nonSocketActivated.configuration = {
+        imports = [ ../common/user-account.nix ];
+
+        services.phpfpm.pools."foobar" = {
+          socketActivation = false;
+        };
+      };
     };
   testScript =
     { ... }:
@@ -73,7 +81,19 @@
           assert ext in response, f"Missing {ext} extension"
           machine.succeed(f'test -n "$(php -m | grep -i {ext})"')
 
-      machine.succeed("/run/booted-system/specialisation/differentUser/bin/switch-to-configuration test 2>&1")
-      machine.fail("curl -fvvv -s http://127.0.0.1:80/")
+      with subtest("Socket not owned by nginx should refuse to connect"):
+          machine.succeed("/run/booted-system/specialisation/differentUser/bin/switch-to-configuration test 2>&1")
+          machine.fail("curl -fvvv -s http://127.0.0.1:80/")
+
+      with subtest("Non-socket-activated service should start automatically"):
+          machine.systemctl("stop phpfpm-foobar.socket")
+          machine.systemctl("stop phpfpm-foobar.service")
+          machine.succeed("/run/booted-system/specialisation/nonSocketActivated/bin/switch-to-configuration test 2>&1")
+
+          machine.systemctl("restart multi-user.target")
+          machine.wait_for_unit("phpfpm-foobar.service")
+
+          response = machine.succeed("curl -fvvv -s http://127.0.0.1:80/")
+          assert "PHP Version ${php.version}" in response, "PHP version not detected"
     '';
 }
