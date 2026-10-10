From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] nixosTests.lasuite-docs: fix deprecated API usage
Date: Sat, 10 Oct 2026 22:07:21 +0000
Message-ID: <572618.patch.70a1adca52bd@nixpkgs.nixlore.dev>
In-Reply-To: <572618@nixpkgs.nixlore.dev>
References: <572618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572618/commits/70a1adca52bdcf8b7019253eb9a225ab654d97ee
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/web-apps/lasuite-docs.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/nixos/tests/web-apps/lasuite-docs.nix b/nixos/tests/web-apps/lasuite-docs.nix
index 9e3eb4e234f3..b342628324ee 100644
--- a/nixos/tests/web-apps/lasuite-docs.nix
+++ b/nixos/tests/web-apps/lasuite-docs.nix
@@ -131,6 +131,8 @@ in
     };
 
   testScript = ''
+    import datetime as dt
+
     with subtest("Wait for units to start"):
       machine.wait_for_unit("dex.service")
       machine.wait_for_unit("garage.service")
@@ -148,8 +150,8 @@ in
       machine.succeed("garage bucket allow --read --write --owner lasuite-docs --key ${garageAccessKey}")
 
     with subtest("Wait for web servers to start"):
-      machine.wait_until_succeeds("curl -fs 'http://${domain}/api/v1.0/authenticate/'", timeout=120)
-      machine.wait_until_succeeds("curl -fs '${oidcAddr}/dex/auth/mock?client_id=lasuite-docs&response_type=code&redirect_uri=http://${domain}/api/v1.0/callback/&scope=openid'", timeout=120)
+      machine.wait_until_succeeds("curl -fs 'http://${domain}/api/v1.0/authenticate/'", timeout=dt.timedelta(seconds=120))
+      machine.wait_until_succeeds("curl -fs '${oidcAddr}/dex/auth/mock?client_id=lasuite-docs&response_type=code&redirect_uri=http://${domain}/api/v1.0/callback/&scope=openid'", timeout=dt.timedelta(seconds=120))
 
     with subtest("Login"):
       state, nonce = machine.succeed("curl -fs -c cjar 'http://${domain}/api/v1.0/authenticate/' -w '%{redirect_url}' | sed -n 's/.*state=\\(.*\\)&nonce=\\(.*\\)/\\1 \\2/p'").strip().split(' ')
