From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/lasuite-drive: fix build
Date: Sat, 14 Nov 2026 13:08:36 +0000
Message-ID: <588165.patch.a9e4c009374b@nixpkgs.nixlore.dev>
In-Reply-To: <588165@nixpkgs.nixlore.dev>
References: <588165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588165/commits/a9e4c009374b5b14b5479448fd8d5937d3773d63
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failing Hydra build: https://hydra.nixos.org/build/353183939
ZHF #587885

Basically picked the fix from lasuite-docs in #587885.
---
 nixos/tests/web-apps/lasuite-drive.nix | 31 +++++++++++---------------
 1 file changed, 13 insertions(+), 18 deletions(-)

diff --git a/nixos/tests/web-apps/lasuite-drive.nix b/nixos/tests/web-apps/lasuite-drive.nix
index 416c49c832d9..c73a7db0891e 100644
--- a/nixos/tests/web-apps/lasuite-drive.nix
+++ b/nixos/tests/web-apps/lasuite-drive.nix
@@ -134,6 +134,7 @@ in
 
   testScript = ''
     import json
+    from urllib.parse import urlparse, parse_qs
 
     with subtest("Wait for units to start"):
       machine.wait_for_unit("dex.service")
@@ -165,25 +166,19 @@ in
         "'${oidcAddr}/dex/auth/mock?client_id=lasuite-drive&response_type=code&redirect_uri=http://${domain}/api/v1.0/callback/&scope=openid'",
         timeout=120)
 
-    with subtest("Login"):
-      state, nonce = machine.succeed("curl -fs -c cjar "
-        "'http://${domain}/api/v1.0/authenticate/' "
-        "-w '%{redirect_url}' "
-        "| sed -n 's/.*state=\\(.*\\)&nonce=\\(.*\\)/\\1 \\2/p'").strip().split(' ')
-
-      oidc_state = machine.succeed("curl -fs "
-        f"'${oidcAddr}/dex/auth/mock?client_id=lasuite-drive&response_type=code&redirect_uri=http://${domain}/api/v1.0/callback/&scope=openid+email&state={state}&nonce={nonce}' "
-        "| sed -n 's/.*state=\\(.*\\)\">.*/\\1/p'").strip()
-
-      code = machine.succeed("curl -fs "
-        f"'${oidcAddr}/dex/auth/mock/login?back=&state={oidc_state}' "
-        "-d 'login=admin&password=password' "
-        "-w '%{redirect_url}' "
-        "| sed -n 's/.*code=\\(.*\\)&.*/\\1/p'").strip()
+    def get_queryparam(url, what):
+      parsed = urlparse(url)
+      return parse_qs(parsed.query)[what][0]
 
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
 
     with subtest("Upload a document"):
       csrf_token = machine.succeed("grep csrftoken cjar | cut -f 7 | tr -d '\n'")
