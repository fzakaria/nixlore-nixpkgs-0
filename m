From: "Can H. Tartanoglu" <gpg@rotas.mozmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 36/51] nixosTests.paperclip: expose bounded startup failure journal
Date: Sat, 26 Sep 2026 21:01:03 +0000
Message-ID: <567242.patch.0f4b90ec07b9@nixpkgs.nixlore.dev>
In-Reply-To: <567242@nixpkgs.nixlore.dev>
References: <567242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567242/commits/0f4b90ec07b9b9343e902f7877d238da320db49a
X-GitHub-Login: caniko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/paperclip.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/nixos/tests/paperclip.nix b/nixos/tests/paperclip.nix
index 990840c7c480..df789bedb4ff 100644
--- a/nixos/tests/paperclip.nix
+++ b/nixos/tests/paperclip.nix
@@ -302,7 +302,12 @@ in
 
     controller.start()
     controller.succeed("${pkgs.nodejs}/bin/node --import ${package}/lib/paperclip/server/node_modules/tsx/dist/loader.mjs ${validateConfig} /etc/paperclip-fixture-config.json")
-    controller.wait_until_succeeds("curl -fsS http://controller:3115/api/health | jq -e '.status == \"ok\"'", timeout=180)
+    try:
+        controller.wait_until_succeeds("curl -fsS http://controller:3115/api/health | jq -e '.status == \"ok\"'", timeout=180)
+    except Exception:
+        print(controller.execute("systemctl show paperclip-control.service -p Result -p ExecMainStatus -p ExecMainCode"))
+        print(controller.execute("journalctl -u paperclip-control.service -n 80 --no-pager -o cat"))
+        raise
     controller.fail("curl -fsS http://controller:3115/api/companies")
     worker.fail("test -e /var/lib/paperclip-control/credentials/auth")
     worker.fail("test -e /run/postgresql/.s.PGSQL.5432")
