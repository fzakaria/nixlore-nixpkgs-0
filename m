From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/tests/greenlight: init
Date: Fri, 07 Aug 2026 00:03:30 +0000
Message-ID: <550046.patch.1f735e93754e@nixpkgs.nixlore.dev>
In-Reply-To: <550046@nixpkgs.nixlore.dev>
References: <550046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550046/commits/1f735e93754ec122e229258b6ba7f815c603e24f
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/all-tests.nix  |  1 +
 nixos/tests/greenlight.nix | 56 ++++++++++++++++++++++++++++++++++++++
 2 files changed, 57 insertions(+)
 create mode 100644 nixos/tests/greenlight.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 647f548ba3d3..93e0377412a4 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -731,6 +731,7 @@ in
   graphite = runTest ./graphite.nix;
   grav = runTest ./web-apps/grav.nix;
   graylog = runTest ./graylog.nix;
+  greenlight = runTest ./greenlight.nix;
   greetd-no-shadow = runTest ./greetd-no-shadow.nix;
   grocy = runTest ./grocy.nix;
   grow-partition = runTest ./grow-partition.nix;
diff --git a/nixos/tests/greenlight.nix b/nixos/tests/greenlight.nix
new file mode 100644
index 000000000000..fcda63df21b0
--- /dev/null
+++ b/nixos/tests/greenlight.nix
@@ -0,0 +1,56 @@
+{
+  lib,
+  pkgs,
+  ...
+}:
+
+{
+  name = "greenlight";
+  meta = {
+    maintainers = [ lib.maintainers.onny ];
+    teams = [ lib.teams.ngi ];
+  };
+
+  nodes = {
+    greenlight = {
+      services.greenlight = {
+        enable = true;
+        # For local testing without SSL
+        settings = {
+          RAILS_ENV = "development";
+          RAILS_DUMP_SCHEMA = false;
+        };
+      };
+    };
+  };
+
+  testScript = ''
+    greenlight.start
+    greenlight.wait_for_unit("greenlight-web.service")
+    greenlight.wait_for_open_port(80)
+    greenlight.wait_for_open_port(6346)
+    greenlight.succeed("curl -sSfL http://greenlight:80 | grep 'BigBlueButton open source conferencing system'")
+
+    greenlight.succeed(
+        "greenlight-rake admin:create",
+    )
+
+    # grab session cookie + CSRF token
+    greenlight.succeed("curl -sS -c /tmp/cookies.txt http://localhost/ -o /tmp/page.html")
+    csrf_token = greenlight.succeed(
+        "grep -o 'name=\"csrf-token\" content=\"[^\"]*\"' /tmp/page.html "
+        "| sed 's/.*content=\"//;s/\"$//'"
+    ).strip()
+
+    # log in with default credentials
+    login_result = greenlight.succeed(
+        f"curl -sSf -c /tmp/cookies.txt -b /tmp/cookies.txt "
+        f"-X POST http://localhost/api/v1/sessions.json "
+        f"-H 'Content-Type: application/json' -H 'Accept: application/json' "
+        f"-H 'X-CSRF-Token: {csrf_token}' "
+        f"-d '{{\"session\":{{\"email\":\"admin@example.com\",\"password\":\"Administrator1!\"}}}}'"
+    )
+    assert '"signed_in":true' in login_result, f"login failed: {login_result}"
+  '';
+
+}
