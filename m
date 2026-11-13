From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/8] nixos/lasuite-docs: fix test
Date: Fri, 13 Nov 2026 23:18:12 +0000
Message-ID: <587885.patch.205a353a34d9@nixpkgs.nixlore.dev>
In-Reply-To: <587885@nixpkgs.nixlore.dev>
References: <587885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587885/commits/205a353a34d99a7bc395d4c59a70643546d08169
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* Dex update 2.46 broke the login flow test, fixed similar to the
  changes in the dex-oidc test in b18a6073f3d13a0d6d86d5c4b83f45acea45afbe
* Remove RuntimeDirectory from yhub stuff: having this in multiple setup
  units appears to cause races where between units using it and
  finishing units deleting it. We haven't used it anyways.
---
 .../services/web-apps/lasuite-docs.nix        |  2 +-
 nixos/tests/web-apps/lasuite-docs.nix         | 21 ++++++++++++-------
 2 files changed, 14 insertions(+), 9 deletions(-)

diff --git a/nixos/modules/services/web-apps/lasuite-docs.nix b/nixos/modules/services/web-apps/lasuite-docs.nix
index 36df32692e29..9406a703cf0e 100644
--- a/nixos/modules/services/web-apps/lasuite-docs.nix
+++ b/nixos/modules/services/web-apps/lasuite-docs.nix
@@ -48,7 +48,6 @@ let
     StateDirectory = "lasuite-docs-yhub-server";
     WorkingDirectory = "%S/lasuite-docs-yhub-server";
     User = "lasuite-docs-yhub-server";
-    RuntimeDirectory = "lasuite-docs-yhub-server";
   };
 
   commonServiceConfig' = {
@@ -680,6 +679,7 @@ in
       description = "Docs Celery broker from SuiteNumérique";
       after = [
         "network.target"
+        "lasuite-docs-setup-keys.service"
       ]
       ++ (optional cfg.postgresql.createLocally "postgresql.target")
       ++ (optional cfg.redis.createLocally "redis-lasuite-docs.service");
diff --git a/nixos/tests/web-apps/lasuite-docs.nix b/nixos/tests/web-apps/lasuite-docs.nix
index 58572a61919c..3fcb9e39e329 100644
--- a/nixos/tests/web-apps/lasuite-docs.nix
+++ b/nixos/tests/web-apps/lasuite-docs.nix
@@ -139,6 +139,7 @@ in
 
   testScript = ''
     import datetime as dt
+    from urllib.parse import urlparse, parse_qs
 
     with subtest("Wait for units to start"):
       machine.wait_for_unit("dex.service")
@@ -160,15 +161,19 @@ in
       machine.wait_until_succeeds("curl -fs 'http://${domain}/api/v1.0/authenticate/'", timeout=dt.timedelta(seconds=120))
       machine.wait_until_succeeds("curl -fs '${oidcAddr}/dex/auth/mock?client_id=lasuite-docs&response_type=code&redirect_uri=http://${domain}/api/v1.0/callback/&scope=openid'", timeout=dt.timedelta(seconds=120))
 
-    with subtest("Login"):
-      state, nonce = machine.succeed("curl -fs -c cjar 'http://${domain}/api/v1.0/authenticate/' -w '%{redirect_url}' | sed -n 's/.*state=\\(.*\\)&nonce=\\(.*\\)/\\1 \\2/p'").strip().split(' ')
-
-      oidc_state = machine.succeed(f"curl -fs '${oidcAddr}/dex/auth/mock?client_id=lasuite-docs&response_type=code&redirect_uri=http://${domain}/api/v1.0/callback/&scope=openid+email&state={state}&nonce={nonce}' | sed -n 's/.*state=\\(.*\\)\">.*/\\1/p'").strip()
+    def get_queryparam(url, what):
+      parsed = urlparse(url)
+      return parse_qs(parsed.query)[what][0]
 
-      code = machine.succeed(f"curl -fs '${oidcAddr}/dex/auth/mock/login?back=&state={oidc_state}' -d 'login=admin&password=password' -w '%{{redirect_url}}' | sed -n 's/.*code=\\(.*\\)&.*/\\1/p'").strip()
-      print(f"Got approval code {code}")
-
-      machine.succeed(f"curl -fs -c cjar -b cjar 'http://${domain}/api/v1.0/callback/?code={code}&state={state}'")
+    with subtest("Login"):
+      url = machine.succeed("curl -fs -c cjar 'http://${domain}/api/v1.0/authenticate/' -w '%{redirect_url}'").strip()
+      app_state = get_queryparam(url, "state")
+
+      url_res = machine.succeed(f"curl -fs -b cjar -c cjar '{url}' -o /dev/null -w '%{{redirect_url}}'").strip()
+      oidc_state = get_queryparam(url_res, "state")
+      auth_url = machine.succeed(f"curl -f '${oidcAddr}/dex/auth/mock/login?back=&state={oidc_state}' -d 'login=admin&password=password' -w '%{{redirect_url}}'").strip()
+      code = get_queryparam(machine.succeed(f"curl -fs '{auth_url}' -o /dev/null -w '%{{redirect_url}}'").strip(), "code")
+      machine.succeed(f"curl -f -c cjar -b cjar 'http://${domain}/api/v1.0/callback/?code={code}&state={app_state}'")
 
     with subtest("Create a document"):
       csrf_token = machine.succeed("grep csrftoken cjar | cut -f 7 | tr -d '\n'")
