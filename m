From: "Can H. Tartanoglu" <gpg@rotas.mozmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/51] nixos/paperclip: reject store-backed LLM credentials
Date: Sat, 26 Sep 2026 21:00:45 +0000
Message-ID: <567242.patch.6d721999e6e9@nixpkgs.nixlore.dev>
In-Reply-To: <567242@nixpkgs.nixlore.dev>
References: <567242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567242/commits/6d721999e6e9daedb855865a24405bf243e4518b
X-GitHub-Login: caniko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/paperclip-shared.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/nixos/modules/services/misc/paperclip-shared.nix b/nixos/modules/services/misc/paperclip-shared.nix
index cc62ae278a95..229d7a8fa7ec 100644
--- a/nixos/modules/services/misc/paperclip-shared.nix
+++ b/nixos/modules/services/misc/paperclip-shared.nix
@@ -332,6 +332,10 @@ in
           assertion = c.database.mode != "embedded-postgres" || c.database.embeddedPasswordFile != null;
           message = "Paperclip ${name}: embedded PostgreSQL requires database.embeddedPasswordFile.";
         }
+        {
+          assertion = !(lib.hasAttrByPath [ "llm" "apiKey" ] c.settings);
+          message = "Paperclip ${name}: settings.llm.apiKey would expose a credential in the Nix store.";
+        }
         {
           assertion = lib.all validPath (
             builtins.attrValues c.credentialFiles
