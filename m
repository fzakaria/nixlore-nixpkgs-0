From: "Matteo Pacini" <m+github@matteopacini.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/tests/nzbhydra2: check UI, APIs, database and restart
Date: Wed, 14 Oct 2026 15:04:31 +0000
Message-ID: <574030.patch.0143c813a47f@nixpkgs.nixlore.dev>
In-Reply-To: <574030@nixpkgs.nixlore.dev>
References: <574030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574030/commits/0143c813a47f2a7b5a22a96c42c397f716a74b20
X-GitHub-Login: matteo-pacini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The 9.x web UI is a separate React bundle built during the package build,
so a plain `GET /` no longer shows that the package is complete. Also
check the Newznab caps and external API with the generated API key, the
OpenAPI document, the database file, and that the API key survives a
restart.

Assisted-by: Claude Code (Claude Opus 5.5)
---
 nixos/tests/nzbhydra2.nix | 33 ++++++++++++++++++++++++++++++++-
 1 file changed, 32 insertions(+), 1 deletion(-)

diff --git a/nixos/tests/nzbhydra2.nix b/nixos/tests/nzbhydra2.nix
index b446d8236977..366fed4992e9 100644
--- a/nixos/tests/nzbhydra2.nix
+++ b/nixos/tests/nzbhydra2.nix
@@ -10,9 +10,40 @@
     };
 
   testScript = ''
+    import json
+
+    base = "http://localhost:5076"
+
+    def api_key():
+        return json.loads(machine.succeed(f"curl --fail -s {base}/internalapi/config"))["main"]["apiKey"]
+
+    def check_api(key):
+        caps = machine.succeed(f"curl --fail -s '{base}/api?t=caps&apikey={key}'")
+        assert "<caps " in caps, f"unexpected caps response: {caps}"
+        machine.succeed(f"curl --fail -s -H 'X-Api-Key: {key}' {base}/externalapi/v1/ping")
+
     machine.start()
     machine.wait_for_unit("nzbhydra2.service")
     machine.wait_for_open_port(5076)
-    machine.succeed("curl --fail http://localhost:5076/")
+
+    with subtest("React UI and its bundle are served"):
+        index = machine.succeed(f"curl --fail -s {base}/")
+        assert "static/react/assets/index.js" in index, "UI bundle is not referenced"
+        for asset in ["index.js", "index.css"]:
+            machine.succeed(f"curl --fail -s -o /dev/null {base}/static/react/assets/{asset}")
+
+    with subtest("Newznab and external API answer"):
+        key = api_key()
+        check_api(key)
+        machine.succeed(f"curl --fail -s {base}/v3/api-docs/externalapi | grep -q /externalapi/v1/ping")
+
+    with subtest("Database is created in the data directory"):
+        machine.succeed("test -s /var/lib/nzbhydra2/database/nzbhydra.mv.db")
+
+    with subtest("State survives a restart"):
+        machine.systemctl("restart nzbhydra2.service")
+        machine.wait_until_succeeds(f"curl --fail -s {base}/internalapi/config")
+        assert api_key() == key, "API key changed after restart"
+        check_api(key)
   '';
 }
