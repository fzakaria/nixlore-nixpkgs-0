From: "weriomat" <engel@weriomat.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/ntfy-sh: tests: add test for postgresql
Date: Thu, 10 Dec 2026 15:47:13 +0000
Message-ID: <600385.patch.0c4949fb535b@nixpkgs.nixlore.dev>
In-Reply-To: <600385@nixpkgs.nixlore.dev>
References: <600385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600385/commits/0c4949fb535bae8abe9b489fbd63ccbe7fcb2d62
X-GitHub-Login: weriomat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/all-tests.nix           |  1 +
 nixos/tests/ntfy-sh-postgres.nix    | 52 +++++++++++++++++++++++++++++
 nixos/tests/ntfy-sh.nix             |  1 +
 pkgs/by-name/nt/ntfy-sh/package.nix |  1 +
 4 files changed, 55 insertions(+)
 create mode 100644 nixos/tests/ntfy-sh-postgres.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index e4a285debfab..ef69fd4d9bc6 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1332,6 +1332,7 @@ in
   nsd = runTest ./nsd.nix;
   ntfy-sh = runTest ./ntfy-sh.nix;
   ntfy-sh-migration = handleTest ./ntfy-sh-migration.nix { };
+  ntfy-sh-postgres = runTest ./ntfy-sh-postgres.nix;
   ntpd = runTest ./ntpd.nix;
   ntpd-rs = runTest ./ntpd-rs.nix;
   nullmailer = runTest ./nullmailer.nix;
diff --git a/nixos/tests/ntfy-sh-postgres.nix b/nixos/tests/ntfy-sh-postgres.nix
new file mode 100644
index 000000000000..97d77a1fd17c
--- /dev/null
+++ b/nixos/tests/ntfy-sh-postgres.nix
@@ -0,0 +1,52 @@
+{ pkgs, lib, ... }:
+{
+  name = "ntfy-sh-postgres";
+  meta.maintainers = with lib.maintainers; [ weriomat ];
+
+  nodes.machine = _: {
+    services.ntfy-sh.enable = true;
+    services.ntfy-sh.settings.base-url = "http://localhost:2586";
+    services.ntfy-sh.database.type = "postgresql";
+    services.ntfy-sh.settings.auth-default-access = "deny-all";
+
+    # By default we write statistics at a 1 minute interval to the DB, this is the lowest this value can go
+    services.ntfy-sh.settings.manager-interval = "5s";
+
+    # Create a user with user:123
+    services.ntfy-sh.environmentFile = pkgs.writeText "ntfy.env" ''
+      NTFY_AUTH_USERS='user:$2a$12$W2v7IQhkayvJOYRpg6YEruxj.jUO3R2xQOU7s1vC3HzLLB9gSKJ9.:user'
+      NTFY_AUTH_ACCESS='user:test:rw'
+    '';
+  };
+
+  testScript = ''
+    import json, time
+
+    msg = "Test notification"
+
+    machine.wait_for_unit("multi-user.target")
+
+    machine.wait_for_open_port(2586)
+
+    machine.succeed(f"curl -u user:1234 -d '{msg}' localhost:2586/test")
+
+    # If we have a user, receive a message
+    notif = json.loads(machine.succeed("curl -u user:1234 -s localhost:2586/test/json?poll=1"))
+    assert msg == notif["message"], "Wrong message"
+
+    # If we have no user, we should get forbidden, making sure the default access config works
+    notif = json.loads(machine.succeed("curl -s localhost:2586/test/json?poll=1"))
+    assert 403 == notif["http"], f"Should return 403, got {notif["http"]}"
+
+    # Ntfy takes some time to to increment the counter and write it back to the db
+    time.sleep(10)
+
+    machine.succeed("sudo -u ntfy-sh psql -tAc 'select value from message_stats where value = 1;'")
+
+    # We should have logged 1 message
+    machine.succeed("sudo -u ntfy-sh psql -tAc \"select value from message_stats where key='messages'\" | grep -qx 1")
+
+    # The user using the cli has to be able to connect to PostgreSQL
+    machine.succeed("sudo -u ntfy-sh ntfy user list")
+  '';
+}
diff --git a/nixos/tests/ntfy-sh.nix b/nixos/tests/ntfy-sh.nix
index 0b5025823454..068341d48083 100644
--- a/nixos/tests/ntfy-sh.nix
+++ b/nixos/tests/ntfy-sh.nix
@@ -7,6 +7,7 @@
     {
       services.ntfy-sh.enable = true;
       services.ntfy-sh.settings.base-url = "http://localhost:2586";
+      services.ntfy-sh.database.type = "sqlite";
 
       # Create a user with user:123
       services.ntfy-sh.environmentFile = pkgs.writeText "ntfy.env" ''
diff --git a/pkgs/by-name/nt/ntfy-sh/package.nix b/pkgs/by-name/nt/ntfy-sh/package.nix
index 388a57ad323a..c9b6dcb72e8c 100644
--- a/pkgs/by-name/nt/ntfy-sh/package.nix
+++ b/pkgs/by-name/nt/ntfy-sh/package.nix
@@ -88,6 +88,7 @@ buildGoModule (
     passthru = {
       updateScript = ./update.sh;
       tests.ntfy-sh = nixosTests.ntfy-sh;
+      tests.ntfy-sh-postgres = nixosTests.ntfy-sh-postgres;
     };
 
     meta = {
