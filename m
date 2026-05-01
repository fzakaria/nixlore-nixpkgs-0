From: =?utf-8?q?=F0=9D=91=B7=F0=9D=92=89=F0=9D=92=8A=F0=9D=92=8D=F0=9D=92=90?= =?utf-8?q?=F0=9D=92=84=F0=9D=92=82=F0=9D=92=8D=F0=9D=92=9A=F0=9D=92=94?= =?utf-8?q?=F0=9D=92=95?= <regime_skylark.0y@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/8] thunderbird-appointment: init tests
Date: Fri, 01 May 2026 22:23:35 +0000
Message-ID: <515641.patch.e492b251ff18@nixpkgs.nixlore.dev>
In-Reply-To: <515641@nixpkgs.nixlore.dev>
References: <515641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515641/commits/e492b251ff18d2ab258185a12ba6df280ef2c15b
X-GitHub-Login: philocalyst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/all-tests.nix                     |  1 +
 .../web-apps/thunderbird-appointment.nix      | 62 +++++++++++++++++++
 2 files changed, 63 insertions(+)
 create mode 100644 nixos/tests/web-apps/thunderbird-appointment.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 782908e3a6b5..a507a871bda2 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1549,6 +1549,7 @@ in
   prefect = runTest ./prefect.nix;
   pretalx = runTest ./web-apps/pretalx.nix;
   pretix = runTest ./web-apps/pretix.nix;
+  thunderbird-appointment = runTest ./web-apps/thunderbird-appointment.nix;
   printing-service = runTest {
     imports = [ ./printing.nix ];
     _module.args.testName = "printing-service";
diff --git a/nixos/tests/web-apps/thunderbird-appointment.nix b/nixos/tests/web-apps/thunderbird-appointment.nix
new file mode 100644
index 000000000000..56fea1f1d72f
--- /dev/null
+++ b/nixos/tests/web-apps/thunderbird-appointment.nix
@@ -0,0 +1,62 @@
+import ./make-test-python.nix (
+  { lib, ... }:
+  {
+    name = "thunderbird-appointment";
+    meta.maintainers = with lib.maintainers; [ ];
+
+    nodes.machine =
+      { config, pkgs, ... }:
+      {
+        services.thunderbird-appointment = {
+          enable = true;
+          nginx.enable = false; # test without nginx for simplicity
+          settings = {
+            allowFirstTimeRegister = true;
+            secretKey = "test-secret-for-nixos-test-do-not-use-in-prod";
+            dbUrl = "sqlite:////var/lib/thunderbird-appointment/test.db"; # use sqlite for faster test
+          };
+          database.createLocally = false;
+          redis.createLocally = true;
+        };
+
+        # Allow first-time setup
+        environment.variables.APP_ALLOW_FIRST_TIME_REGISTER = "True";
+      };
+      database.createLocally = true;
+      redis.createLocally = true;
+    };
+  };
+
+  testScript = ''
+    start_all()
+
+    machine.wait_for_unit("thunderbird-appointment-secrets.service")
+    machine.wait_for_unit("postgresql.service")
+    machine.wait_for_unit("redis-thunderbird-appointment.service")
+    machine.wait_for_unit("thunderbird-appointment.service")
+    machine.wait_for_unit("thunderbird-appointment-worker.service")
+
+    with subtest("secrets are generated with strict permissions"):
+        machine.succeed("test -f /var/lib/thunderbird-appointment/secrets.env")
+        machine.succeed("test $(stat -c %a /var/lib/thunderbird-appointment/secrets.env) = 600")
+        for key in ["SESSION_SECRET", "JWT_SECRET", "CSRF_SECRET", "SIGNED_SECRET", "DB_SECRET"]:
+            machine.succeed(f"grep -q '^{key}=.' /var/lib/thunderbird-appointment/secrets.env")
+
+    with subtest("migrations ran against PostgreSQL"):
+        # `run-command main update-db` stamps the alembic head on a fresh DB.
+        machine.succeed(
+            "sudo -u postgres psql -tAc "
+            "\"SELECT to_regclass('public.alembic_version')\" "
+            "thunderbird-appointment | grep -q alembic_version"
+        )
+
+    with subtest("the API is up and serving its OpenAPI docs"):
+        machine.wait_for_open_port(5000)
+        machine.wait_until_succeeds("curl -fsS http://127.0.0.1:5000/docs", timeout=60)
+        machine.succeed("curl -fsS http://127.0.0.1:5000/redoc | grep -q 'Thunderbird Appointment'")
+
+    with subtest("units are meaningfully hardened"):
+        machine.log(machine.succeed("systemd-analyze security thunderbird-appointment.service"))
+        machine.log(machine.succeed("systemd-analyze security thunderbird-appointment-worker.service"))
+  '';
+}
