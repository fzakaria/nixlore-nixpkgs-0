From: "Vonfry" <dev@vonfry.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixosTests.rsshub: init
Date: Sat, 28 Feb 2026 16:59:27 +0000
Message-ID: <495256.patch.553b8b5ea215@nixpkgs.nixlore.dev>
In-Reply-To: <495256@nixpkgs.nixlore.dev>
References: <495256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495256/commits/553b8b5ea215e74ffca897c24ea632ffcc040418
X-GitHub-Login: Vonfry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/all-tests.nix       |  1 +
 nixos/tests/web-apps/rsshub.nix | 46 +++++++++++++++++++++++++++++++++
 2 files changed, 47 insertions(+)
 create mode 100644 nixos/tests/web-apps/rsshub.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 603f647f0402..d6e804875aea 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1424,6 +1424,7 @@ in
   rspamd-trainer = runTest ./rspamd-trainer.nix;
   rss-bridge = handleTest ./web-apps/rss-bridge { };
   rss2email = handleTest ./rss2email.nix { };
+  rsshub = runTest ./web-apps/rsshub.nix;
   rstp = runTest ./rstp.nix;
   rstudio-server = runTest ./rstudio-server.nix;
   rsync = runTest ./rsync.nix;
diff --git a/nixos/tests/web-apps/rsshub.nix b/nixos/tests/web-apps/rsshub.nix
new file mode 100644
index 000000000000..89557aa2ab01
--- /dev/null
+++ b/nixos/tests/web-apps/rsshub.nix
@@ -0,0 +1,46 @@
+{ lib, ... }:
+{
+  name = "rsshub";
+
+  meta.maintainers = with lib.maintainers; [ vonfry ];
+
+  nodes = {
+    basic = {
+      services.rsshub.enable = true;
+    };
+
+    redis = {
+      services.rsshub = {
+        enable = true;
+
+        redis = {
+          enable = true;
+          createLocally = true;
+        };
+      };
+    };
+  };
+
+  testScript =
+    { nodes, ... }:
+    let
+      port = nodes.basic.services.rsshub.settings.PORT;
+    in
+    ''
+      def assert_http_200(machine, url):
+        code = machine.succeed(f"curl -s -o /dev/null -w '%{{http_code}}' {url}").strip()
+        assert code == "200", f"Expected HTTP 200 from {url}, got {code}"
+
+      def test_node(node):
+        node.wait_for_unit("rsshub.service")
+        node.wait_for_open_port(${port})
+        assert_http_200(node, "http://localhost:${port}/healthz")
+
+      with subtest("RSSHub works"):
+        test_node(basic)
+
+      with subtest("RSSHub works with local Redis"):
+        test_node(redis)
+
+    '';
+}
