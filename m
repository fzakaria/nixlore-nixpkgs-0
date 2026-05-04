From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/61] nixos/quickwit: fix `machine` usage deprecation
Date: Mon, 04 May 2026 20:33:25 +0000
Message-ID: <516623.patch.6c4ee70185bd@nixpkgs.nixlore.dev>
In-Reply-To: <516623@nixpkgs.nixlore.dev>
References: <516623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516623/commits/6c4ee70185bdeab8d6645d335e9c509ae1cf0de3
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not really tested since the package is marked as broken.
---
 nixos/tests/quickwit.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/nixos/tests/quickwit.nix b/nixos/tests/quickwit.nix
index f080285ca345..c9cb9bf5dbe0 100644
--- a/nixos/tests/quickwit.nix
+++ b/nixos/tests/quickwit.nix
@@ -75,18 +75,18 @@ in
     )
 
     with subtest("verify UI installed"):
-      machine.succeed("curl -sSf http://127.0.0.1:7280/ui/")
+      server.succeed("curl -sSf http://127.0.0.1:7280/ui/")
 
     with subtest("injest and query data"):
       import json
 
       # Test CLI ingestion
-      print(machine.succeed('${pkgs.quickwit}/bin/quickwit index create --index-config ${pkgs.writeText "index.yaml" index_yaml}'))
+      print(server.succeed('${pkgs.quickwit}/bin/quickwit index create --index-config ${pkgs.writeText "index.yaml" index_yaml}'))
       # Important to use `--wait`, otherwise the queries below race with index processing.
-      print(machine.succeed('${pkgs.quickwit}/bin/quickwit index ingest --index example_server_logs --input-path ${pkgs.writeText "exampleDocs.json" exampleDocs} --wait'))
+      print(server.succeed('${pkgs.quickwit}/bin/quickwit index ingest --index example_server_logs --input-path ${pkgs.writeText "exampleDocs.json" exampleDocs} --wait'))
 
       # Test CLI query
-      cli_query_output = machine.succeed('${pkgs.quickwit}/bin/quickwit index search --index example_server_logs --query "exception"')
+      cli_query_output = server.succeed('${pkgs.quickwit}/bin/quickwit index search --index example_server_logs --query "exception"')
       print(cli_query_output)
 
       # Assert query result is as expected.
@@ -94,7 +94,7 @@ in
       assert num_hits == 3, f"cli_query_output contains unexpected number of results: {num_hits}"
 
       # Test API query
-      api_query_output = machine.succeed('curl --fail http://127.0.0.1:7280/api/v1/example_server_logs/search?query=exception')
+      api_query_output = server.succeed('curl --fail http://127.0.0.1:7280/api/v1/example_server_logs/search?query=exception')
       print(api_query_output)
 
     quickwit.log(quickwit.succeed(
