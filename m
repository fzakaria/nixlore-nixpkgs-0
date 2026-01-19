From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] nixos/tests/php.fpm: test switching socket owner
Date: Mon, 19 Jan 2026 04:25:33 +0000
Message-ID: <481526.patch.0d074d481128@nixpkgs.nixlore.dev>
In-Reply-To: <481526@nixpkgs.nixlore.dev>
References: <481526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481526/commits/0d074d48112803d08f32b490e361994db7257fcf
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/php/fpm.nix | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/nixos/tests/php/fpm.nix b/nixos/tests/php/fpm.nix
index c4b98d588c4c..386655cfdad0 100644
--- a/nixos/tests/php/fpm.nix
+++ b/nixos/tests/php/fpm.nix
@@ -45,6 +45,19 @@
           "pm.start_servers" = 2;
         };
       };
+
+      specialisation.differentUser.configuration = {
+        imports = [ ../common/user-account.nix ];
+
+        services.phpfpm.pools."foobar" = {
+          user = lib.mkForce "alice";
+          group = lib.mkForce "users";
+          settings = {
+            "listen.owner" = lib.mkForce "alice";
+            "listen.group" = lib.mkForce "users";
+          };
+        };
+      };
     };
   testScript =
     { ... }:
@@ -59,5 +72,8 @@
       for ext in ["json", "opcache", "pdo_mysql", "pdo_pgsql", "pdo_sqlite", "apcu"]:
           assert ext in response, f"Missing {ext} extension"
           machine.succeed(f'test -n "$(php -m | grep -i {ext})"')
+
+      machine.succeed("/run/booted-system/specialisation/differentUser/bin/switch-to-configuration test 2>&1")
+      machine.fail("curl -fvvv -s http://127.0.0.1:80/")
     '';
 }
