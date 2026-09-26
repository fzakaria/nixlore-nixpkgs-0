From: "Can H. Tartanoglu" <gpg@rotas.mozmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/51] nixos/paperclip: inspect cookie scope in split-node test
Date: Sat, 26 Sep 2026 21:00:34 +0000
Message-ID: <567242.patch.a38195c3c159@nixpkgs.nixlore.dev>
In-Reply-To: <567242@nixpkgs.nixlore.dev>
References: <567242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567242/commits/a38195c3c159ab3fc2a0c36df935a5f33bfc5252
X-GitHub-Login: caniko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A signed-in fixture stores a session cookie but cannot reuse it. Log only the non-secret cookie scope fields to identify whether host, path or secure transport selection prevents authenticated requests.

Assisted-by: OpenCode (OpenAI gpt-6-sol)
---
 nixos/tests/paperclip.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/tests/paperclip.nix b/nixos/tests/paperclip.nix
index e21a4e1006bb..fabbc0eaa702 100644
--- a/nixos/tests/paperclip.nix
+++ b/nixos/tests/paperclip.nix
@@ -231,6 +231,7 @@ in
     controller.succeed("curl -fsS -c /run/board-cookies -H 'Content-Type: application/json' -H 'Origin: http://controller:3115' --data-binary @/run/login.json http://controller:3115/api/auth/sign-in/email > /run/login-response.json")
     controller.succeed("jq -e '.user.email == \"operator@example.test\"' /run/login-response.json")
     print("Board cookie names:", controller.succeed("awk -F '\\t' 'NF == 7 { print $6 }' /run/board-cookies").strip())
+    print("Board cookie scope:", controller.succeed("awk -F '\\t' 'NF == 7 { print $1, $2, $3, $4, $6 }' /run/board-cookies").strip())
     controller.succeed("curl -fsS -b /run/board-cookies http://controller:3115/api/auth/get-session > /run/board-session.json")
     controller.succeed("jq -e '.user.email == \"operator@example.test\"' /run/board-session.json")
     bindings = json.loads(controller.succeed("cat /var/lib/paperclip-control/instances/control/deployment-bindings.json"))["bindings"]
