From: "lucasew" <lucas59356@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] nixos/tests/trailbase: init
Date: Fri, 14 Aug 2026 19:10:08 +0000
Message-ID: <552737.patch.d85d744fe610@nixpkgs.nixlore.dev>
In-Reply-To: <552737@nixpkgs.nixlore.dev>
References: <552737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552737/commits/d85d744fe6105938bfffb91fb266ce669013998f
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Register the modular service in the test suite and docs.
The VM test uses python3Packages.trailbase for login and record CRUD.

Assisted-by: Grok 4.6 (xAI)
---
 .../misc/documentation/modular-services.nix   |  1 +
 nixos/tests/all-tests.nix                     |  1 +
 nixos/tests/trailbase/api.py                  | 67 +++++++++++++++++++
 nixos/tests/trailbase/default.nix             | 50 ++++++++++++++
 4 files changed, 119 insertions(+)
 create mode 100644 nixos/tests/trailbase/api.py
 create mode 100644 nixos/tests/trailbase/default.nix

diff --git a/nixos/modules/misc/documentation/modular-services.nix b/nixos/modules/misc/documentation/modular-services.nix
index 102fa396a758..7fab6c1b456b 100644
--- a/nixos/modules/misc/documentation/modular-services.nix
+++ b/nixos/modules/misc/documentation/modular-services.nix
@@ -27,6 +27,7 @@ let
       "<imports = [ pkgs.ktls-utils.services.default ]>" = fakeSubmodule pkgs.ktls-utils.services.default;
       "<imports = [ pkgs.php.services.default ]>" = fakeSubmodule pkgs.php.services.default;
       "<imports = [ pkgs.snid.services.default ]>" = fakeSubmodule pkgs.snid.services.default;
+      "<imports = [ pkgs.trailbase.services.default ]>" = fakeSubmodule pkgs.trailbase.services.default;
     };
   };
 in
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index d1264176df3e..aedf7b95f10b 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1795,6 +1795,7 @@ in
   tracee = handleTestOn [ "x86_64-linux" ] ./tracee.nix { };
   traefik = runTestOn [ "aarch64-linux" "x86_64-linux" ] ./traefik.nix;
   trafficserver = runTest ./trafficserver.nix;
+  trailbase = runTest ./trailbase;
   tranquil-pds = runTest ./tranquil-pds.nix;
   transfer-sh = runTest ./transfer-sh.nix;
   transmission_4 = runTest ./transmission.nix;
diff --git a/nixos/tests/trailbase/api.py b/nixos/tests/trailbase/api.py
new file mode 100644
index 000000000000..39d1adfd907d
--- /dev/null
+++ b/nixos/tests/trailbase/api.py
@@ -0,0 +1,67 @@
+import argparse
+from pathlib import Path
+
+from trailbase import Client, FetchException
+
+SITE = "http://127.0.0.1:4000"
+NOTES_SQL = (
+    "CREATE TABLE notes (id INTEGER PRIMARY KEY, body TEXT NOT NULL) STRICT;"
+)
+RECORD_API = """
+record_apis: [{
+  name: "notes"
+  table_name: "notes"
+  acl_authenticated: [CREATE, READ, UPDATE, DELETE]
+}]
+"""
+
+
+def connect(password):
+    client = Client(SITE)
+    client.login("admin@localhost", password)
+    user = client.user()
+    assert user is not None
+    assert user.email == "admin@localhost", user.email
+    return client
+
+
+def setup(password):
+    client = connect(password)
+    assert client.tokens() is not None
+    assert client.refresh_auth_tokens(force=True)
+    client.logout()
+    assert client.tokens() is None
+
+    client = connect(password)
+    client.fetch("api/_admin/query", method="POST", data={"query": NOTES_SQL})
+    with Path("/var/lib/trailbase/config.textproto").open("a") as cfg:
+        cfg.write(RECORD_API)
+
+
+def crud(password):
+    notes = connect(password).records("notes")
+    note_id = notes.create({"body": "hello from nixos"})
+    listed = notes.list()
+    found = any(note_id.id in str(row) for row in listed.records)
+    assert found, listed.records
+    assert "hello from nixos" in str(notes.read(note_id))
+    notes.update(note_id, {"body": "updated"})
+    assert "updated" in str(notes.read(note_id))
+    notes.delete(note_id)
+    try:
+        notes.read(note_id)
+    except FetchException:
+        return
+    raise SystemExit("deleted record still readable")
+
+
+def main():
+    parser = argparse.ArgumentParser()
+    parser.add_argument("command", choices=["setup", "crud"])
+    parser.add_argument("--password", required=True)
+    args = parser.parse_args()
+    (setup if args.command == "setup" else crud)(args.password)
+
+
+if __name__ == "__main__":
+    main()
diff --git a/nixos/tests/trailbase/default.nix b/nixos/tests/trailbase/default.nix
new file mode 100644
index 000000000000..7b712ef51a41
--- /dev/null
+++ b/nixos/tests/trailbase/default.nix
@@ -0,0 +1,50 @@
+{ lib, pkgs, ... }:
+{
+  _class = "nixosTest";
+  name = "trailbase";
+
+  nodes = {
+    machine =
+      { pkgs, ... }:
+      {
+        environment.systemPackages = [
+          pkgs.curl
+          (pkgs.writers.writePython3Bin "trailbase-api" {
+            libraries = [ pkgs.python3Packages.trailbase ];
+          } (builtins.readFile ./api.py))
+        ];
+
+        system.services.trailbase = {
+          imports = [ pkgs.trailbase.services.default ];
+          trailbase.address = "127.0.0.1:4000";
+        };
+      };
+  };
+
+  testScript = ''
+    import re
+
+    start_all()
+    machine.wait_for_unit("trailbase.service")
+    machine.wait_for_open_port(4000)
+    machine.succeed("curl --fail http://127.0.0.1:4000/api/healthcheck")
+    machine.succeed("curl --fail -o /dev/null http://127.0.0.1:4000/_/admin/")
+
+    journal = machine.succeed("journalctl -u trailbase.service --no-pager")
+    match = re.search(r"password:\s*'([^']+)'", journal)
+    assert match, f"admin password not in journal:\n{journal}"
+    password = match.group(1)
+
+    machine.succeed(f"trailbase-api --password {password!r} setup")
+    machine.succeed("systemctl restart trailbase.service")
+    machine.wait_for_unit("trailbase.service")
+    machine.wait_for_open_port(4000)
+    machine.succeed("curl --fail http://127.0.0.1:4000/api/healthcheck")
+    machine.succeed(f"trailbase-api --password {password!r} crud")
+  '';
+
+  meta = {
+    maintainers = [ lib.maintainers.lucasew ];
+    teams = [ lib.teams.ngi ];
+  };
+}
