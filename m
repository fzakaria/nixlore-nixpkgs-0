From: "06kellyjac" <dev@j-k.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] nixos/llama-swap: fix test
Date: Thu, 03 Sep 2026 16:02:44 +0000
Message-ID: <559567.patch.b7d8746f0c2d@nixpkgs.nixlore.dev>
In-Reply-To: <559567@nixpkgs.nixlore.dev>
References: <559567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559567/commits/b7d8746f0c2d3197819beb93ff37b1ce540b70dd
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also move to new method of defining timeouts.
---
 nixos/tests/web-servers/llama-swap.nix | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/nixos/tests/web-servers/llama-swap.nix b/nixos/tests/web-servers/llama-swap.nix
index 1e80f6ab233c..5f022c67880b 100644
--- a/nixos/tests/web-servers/llama-swap.nix
+++ b/nixos/tests/web-servers/llama-swap.nix
@@ -54,6 +54,7 @@ let
           machine =
             { pkgs, ... }:
             {
+              environment.systemPackages = [ pkgs.jq ];
               # running models can be memory intensive but
               # default `virtualisation.memorySize` is fine
 
@@ -118,6 +119,7 @@ let
           ''
             # core tests
             import json
+            import datetime as dt
 
             def get_json(route):
               args = [
@@ -144,7 +146,7 @@ let
           ''
           + lib.optionalString withUI ''
             with subtest('check is serving ui'):
-              machine.succeed('curl --fail http:/localhost:8080/ui/')
+              machine.succeed('curl --fail http://localhost:8080/ui/')
 
           ''
           + ''
@@ -156,7 +158,9 @@ let
           + lib.optionalString useSmollm2-135m ''
             # extended tests using SmolLM2
             with subtest('check `/running` for preloaded smollm2'):
-              machine.wait_until_succeeds('curl --silent --fail http://localhost:8080/running | grep "smollm2"')
+              # wait until quick jq check passes
+              machine.wait_until_succeeds('curl --silent --fail http://localhost:8080/running | jq -e ".running[] | select(.model == \\"smollm2\\" and .state == \\"ready\\")"')
+              # now check granular details
               running_response = get_json('/running')
               assert len(running_response['running']) == 1, f'running doesn\'t have one entry as expected: {running_response}'
               running_model = running_response['running'][0]
@@ -199,7 +203,7 @@ let
                 assert running_model['state'] == 'ready', f'running smollm2 is not ready: {running_response}'
 
             with subtest('check `/running` for smollm2 to timeout'):
-              machine.wait_until_succeeds('curl --silent --fail http://localhost:8080/running | grep -v "smollm2"', timeout=11)
+              machine.wait_until_succeeds('curl --silent --fail http://localhost:8080/running | grep -v "smollm2"', timeout=dt.timedelta(seconds=11))
               running_response = get_json('/running')
               assert len(running_response['running']) == 0, "smollm2 was still running after timeout"
 
