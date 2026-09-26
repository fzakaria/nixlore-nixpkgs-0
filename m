From: "Can H. Tartanoglu" <gpg@rotas.mozmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/51] nixos/paperclip: verify board session before worker key creation
Date: Sat, 26 Sep 2026 21:00:33 +0000
Message-ID: <567242.patch.55c67cc8476d@nixpkgs.nixlore.dev>
In-Reply-To: <567242@nixpkgs.nixlore.dev>
References: <567242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567242/commits/55c67cc8476d29ce1c2c0b92d139c99b4a1b04c4
X-GitHub-Login: caniko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assert that the bootstrapped operator receives a reusable browser session and log cookie names only, without exposing token values, to isolate the split-node VM authorization failure.

Assisted-by: OpenCode (OpenAI gpt-6-sol)
---
 nixos/tests/paperclip.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/nixos/tests/paperclip.nix b/nixos/tests/paperclip.nix
index e1a67279db82..e21a4e1006bb 100644
--- a/nixos/tests/paperclip.nix
+++ b/nixos/tests/paperclip.nix
@@ -230,6 +230,9 @@ in
     controller.succeed("jq -n --rawfile password /var/lib/paperclip-control/credentials/password '{email: \"operator@example.test\", password: ($password | rtrimstr(\"\\n\"))}' > /run/login.json")
     controller.succeed("curl -fsS -c /run/board-cookies -H 'Content-Type: application/json' -H 'Origin: http://controller:3115' --data-binary @/run/login.json http://controller:3115/api/auth/sign-in/email > /run/login-response.json")
     controller.succeed("jq -e '.user.email == \"operator@example.test\"' /run/login-response.json")
+    print("Board cookie names:", controller.succeed("awk -F '\\t' 'NF == 7 { print $6 }' /run/board-cookies").strip())
+    controller.succeed("curl -fsS -b /run/board-cookies http://controller:3115/api/auth/get-session > /run/board-session.json")
+    controller.succeed("jq -e '.user.email == \"operator@example.test\"' /run/board-session.json")
     bindings = json.loads(controller.succeed("cat /var/lib/paperclip-control/instances/control/deployment-bindings.json"))["bindings"]
     agent_id = bindings["agent/worker"]
     controller.succeed(f"printf '%s\\n' {bindings['company/other']} > /tmp/shared/other-company")
