From: "sinavir" <sinavir@sinavir.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] nixos/tests/grist-core: init test
Date: Fri, 25 Sep 2026 07:53:34 +0000
Message-ID: <566754.patch.e1af7011e7cb@nixpkgs.nixlore.dev>
In-Reply-To: <566754@nixpkgs.nixlore.dev>
References: <566754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566754/commits/e1af7011e7cb112b50bb8c65083d34d2f7f80fd9
X-GitHub-Login: sinavir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/all-tests.nix |   1 +
 nixos/tests/grist.nix     | 107 ++++++++++++++++++++++++++++++++++++++
 2 files changed, 108 insertions(+)
 create mode 100644 nixos/tests/grist.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 9f9c1e2703cc..b1e01c128585 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -808,6 +808,7 @@ in
   graylog = runTest ./graylog.nix;
   greenlight = runTest ./greenlight.nix;
   greetd-no-shadow = runTest ./greetd-no-shadow.nix;
+  grist = runTest ./grist.nix;
   grocy = runTest ./grocy.nix;
   grow-partition = runTest ./grow-partition.nix;
   grub = {
diff --git a/nixos/tests/grist.nix b/nixos/tests/grist.nix
new file mode 100644
index 000000000000..83d2718f4972
--- /dev/null
+++ b/nixos/tests/grist.nix
@@ -0,0 +1,107 @@
+{ pkgs, ... }:
+let
+  forwardedPort = 8484;
+  internalPort = 8484;
+in
+{
+  name = "grist smoke test";
+
+  nodes = {
+    machine =
+      { pkgs, ... }:
+      {
+        virtualisation.forwardPorts = [
+          {
+            host.port = forwardedPort;
+            guest.port = internalPort;
+          }
+        ];
+
+        networking.firewall.allowedTCPPorts = [ 8484 ];
+
+        services.grist = {
+          enable = true;
+          enableRedis = true;
+          environment = {
+            APP_HOME_URL = "http://127.0.0.1:8484";
+            GRIST_IN_SERVICE = "true";
+            GRIST_BOOT_KEY = "dummy";
+            GRIST_HOST = "0.0.0.0";
+            DEBUG = "1";
+          };
+        };
+      };
+  };
+
+  extraPythonPackages = p: [
+    p.requests
+  ];
+
+  testScript = ''
+    import requests
+    import sys
+
+    start_all()
+
+    machine.wait_for_unit("grist-core.service")
+    machine.wait_for_open_port(${builtins.toString internalPort})
+
+    url = "http://127.0.0.1:${builtins.toString forwardedPort}/o/docs/api/"
+
+    def check_answer(r):
+      if not r.ok:
+        sys.exit(1)
+      return r.json()
+
+    with subtest("Create document"):
+      r = requests.post(f"{url}docs", json = {"timezone":"Europe/Paris"})
+      doc_id = check_answer(r)
+
+    with subtest("Create table"):
+      r = requests.post(f"{url}docs/{doc_id}/tables", json={
+        "tables": [
+          {
+            "id": "double",
+            "columns": [
+              {
+                "id": "number",
+                "fields": {
+                  "type": "Numeric",
+                  "label": "Number",
+                },
+              },
+              {
+                "id": "result",
+                "fields": {
+                  "type": "Numeric",
+                  "label": "Result",
+                  "formula": "$number * 2",
+                  "isFormula": True,
+                },
+              },
+            ],
+          },
+        ],
+      })
+      table_id = check_answer(r)["tables"][0]["id"]
+
+    with subtest("Add record"):
+      r = requests.post(f"{url}docs/{doc_id}/tables/{table_id}/records", json={
+        "records": [
+          {
+            "fields": {
+              "number": 5,
+            },
+          },
+        ],
+      })
+      if len(check_answer(r)) != 1:
+        sys.exit(1)
+
+    with subtest("Read record"):
+      r = requests.get(f"{url}docs/{doc_id}/tables/{table_id}/records")
+      record = check_answer(r)["records"][0]
+      if record["fields"]["result"] != record["fields"]["number"] * 2:
+        sys.exit(1)
+  '';
+}
