From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/tests/lasuite-meet: fix build
Date: Sat, 14 Nov 2026 13:24:31 +0000
Message-ID: <588172.patch.430fd3abc9e9@nixpkgs.nixlore.dev>
In-Reply-To: <588172@nixpkgs.nixlore.dev>
References: <588172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588172/commits/430fd3abc9e967d4c8e9cd199c48bf73e73b82cc
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failing Hydra build: https://hydra.nixos.org/build/353183950
ZHF #587885

Basically picked the fix from lasuite-docs in #587885.
---
 nixos/tests/web-apps/lasuite-meet.nix | 22 ++++++++++++++--------
 1 file changed, 14 insertions(+), 8 deletions(-)

diff --git a/nixos/tests/web-apps/lasuite-meet.nix b/nixos/tests/web-apps/lasuite-meet.nix
index 748198635a91..b5d7f1f93b8f 100644
--- a/nixos/tests/web-apps/lasuite-meet.nix
+++ b/nixos/tests/web-apps/lasuite-meet.nix
@@ -110,6 +110,8 @@ in
     };
 
   testScript = ''
+    from urllib.parse import urlparse, parse_qs
+
     with subtest("Wait for units to start"):
       machine.wait_for_unit("dex.service")
       machine.wait_for_unit("lasuite-meet.service")
@@ -119,15 +121,19 @@ in
       machine.wait_until_succeeds("curl -fs 'http://${domain}/api/v1.0/authenticate/'", timeout=120)
       machine.wait_until_succeeds("curl -fs '${oidcDomain}/dex/auth/mock?client_id=lasuite-meet&response_type=code&redirect_uri=http://${domain}/api/v1.0/callback/&scope=openid'", timeout=120)
 
-    with subtest("Login"):
-      state, nonce = machine.succeed("curl -fs -c cjar 'http://${domain}/api/v1.0/authenticate/' -w '%{redirect_url}' | sed -n 's/.*state=\\(.*\\)&nonce=\\(.*\\)/\\1 \\2/p'").strip().split(' ')
-
-      oidc_state = machine.succeed(f"curl -fs '${oidcDomain}/dex/auth/mock?client_id=lasuite-meet&response_type=code&redirect_uri=http://${domain}/api/v1.0/callback/&scope=openid+email&state={state}&nonce={nonce}' | sed -n 's/.*state=\\(.*\\)\">.*/\\1/p'").strip()
+    def get_queryparam(url, what):
+      parsed = urlparse(url)
+      return parse_qs(parsed.query)[what][0]
 
-      code = machine.succeed(f"curl -fs '${oidcDomain}/dex/auth/mock/login?back=&state={oidc_state}' -d 'login=admin&password=password' -w '%{{redirect_url}}' | sed -n 's/.*code=\\(.*\\)&.*/\\1/p'").strip()
-      print(f"Got approval code {code}")
-
-      machine.succeed(f"curl -fs -c cjar -b cjar 'http://${domain}/api/v1.0/callback/?code={code}&state={state}'")
+    with subtest("Login"):
+      url = machine.succeed("curl -fs -c cjar 'http://${domain}/api/v1.0/authenticate/' -w '%{redirect_url}'").strip()
+      app_state = get_queryparam(url, "state")
+
+      url_res = machine.succeed(f"curl -fs -b cjar -c cjar '{url}' -o /dev/null -w '%{{redirect_url}}'").strip()
+      oidc_state = get_queryparam(url_res, "state")
+      auth_url = machine.succeed(f"curl -f '${oidcDomain}/dex/auth/mock/login?back=&state={oidc_state}' -d 'login=admin&password=password' -w '%{{redirect_url}}'").strip()
+      code = get_queryparam(machine.succeed(f"curl -fs '{auth_url}' -o /dev/null -w '%{{redirect_url}}'").strip(), "code")
+      machine.succeed(f"curl -f -c cjar -b cjar 'http://${domain}/api/v1.0/callback/?code={code}&state={app_state}'")
 
     with subtest("Create a room"):
       csrf_token = machine.succeed("grep csrftoken cjar | cut -f 7 | tr -d '\n'")
