From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/61] nixos/windmill: fix `machine` usage deprecation
Date: Mon, 04 May 2026 20:33:24 +0000
Message-ID: <516623.patch.5bb3e900986f@nixpkgs.nixlore.dev>
In-Reply-To: <516623@nixpkgs.nixlore.dev>
References: <516623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516623/commits/5bb3e900986fa7381cb29c82d8faccd870710eb8
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/windmill/api-integration.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/tests/windmill/api-integration.nix b/nixos/tests/windmill/api-integration.nix
index 60d2f5276f26..df04af8fd223 100644
--- a/nixos/tests/windmill/api-integration.nix
+++ b/nixos/tests/windmill/api-integration.nix
@@ -53,7 +53,7 @@
       # NOTE; Wait a couple of seconds for all windmill components to finalise their database migration flow. This prevents race conditions on schema constraints.
       time.sleep(10)  # seconds
       windmill.succeed("curl --silent --fail http://windmill:8001")
-      t.assertIn("v${pkgs.windmill.version}", machine.succeed("curl --silent --fail http://windmill:8001/api/version"), "Mismatched version response")
+      t.assertIn("v${pkgs.windmill.version}", windmill.succeed("curl --silent --fail http://windmill:8001/api/version"), "Mismatched version response")
 
     with subtest("Validation"):
       windmill.succeed("integration-test --language python3 --script ${./python3.script} --input ${./python3.input}")
