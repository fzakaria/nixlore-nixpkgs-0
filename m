From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] nixos/tests/froide-food: init
Date: Sun, 09 Nov 2025 08:53:35 +0000
Message-ID: <460003.patch.074859c70b0f@nixpkgs.nixlore.dev>
In-Reply-To: <460003@nixpkgs.nixlore.dev>
References: <460003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460003/commits/074859c70b0ff44b379b2f696932dafba30eab9c
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/all-tests.nix            |  1 +
 nixos/tests/web-apps/froide-food.nix | 44 ++++++++++++++++++++++++++++
 2 files changed, 45 insertions(+)
 create mode 100644 nixos/tests/web-apps/froide-food.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index d130f9df564d..e4b8889dbf54 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -657,6 +657,7 @@ in
   freetube = discoverTests (import ./freetube.nix);
   freshrss = import ./freshrss { inherit runTest; };
   frigate = runTest ./frigate.nix;
+  froide-food = runTest ./web-apps/froide-food.nix;
   froide-govplan = runTest ./web-apps/froide-govplan.nix;
   frp = runTest ./frp.nix;
   frr = runTest ./frr.nix;
diff --git a/nixos/tests/web-apps/froide-food.nix b/nixos/tests/web-apps/froide-food.nix
new file mode 100644
index 000000000000..55aa544e9599
--- /dev/null
+++ b/nixos/tests/web-apps/froide-food.nix
@@ -0,0 +1,44 @@
+{
+  lib,
+  pkgs,
+  ...
+}:
+
+{
+  name = "froide-food";
+  meta.maintainers = with lib.maintainers; [ onny ];
+
+  nodes = {
+    machine = {
+      virtualisation.memorySize = 2048;
+      services.froide-food.enable = true;
+    };
+  };
+
+  testScript =
+    let
+      changePassword = pkgs.writeText "change-password.py" ''
+        from django.contrib.auth.models import User
+        u = User.objects.get(username='food')
+        u.set_password('food')
+        u.save()
+      '';
+    in
+    ''
+      start_all()
+      machine.wait_for_unit("froide-food.service")
+      machine.wait_for_file("/run/froide-food/froide-food.socket")
+
+      with subtest("Home screen loads"):
+          machine.succeed(
+              "curl -sSfL http://[::1]:80 | grep '<title>django CMS</title>'"
+          )
+
+      with subtest("Superuser can be created"):
+          machine.succeed(
+              "froide-food createsuperuser --noinput --username food --email food@example.com"
+          )
+          # Django doesn't have a "clean" way of inputting the password from the command line
+          machine.succeed("cat '${changePassword}' | froide-food shell")
+    '';
+}
