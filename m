From: "Can H. Tartanoglu" <gpg@rotas.mozmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/51] nixos/paperclip: reject store-backed database URLs
Date: Sat, 26 Sep 2026 21:00:46 +0000
Message-ID: <567242.patch.60cb8438bf63@nixpkgs.nixlore.dev>
In-Reply-To: <567242@nixpkgs.nixlore.dev>
References: <567242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567242/commits/60cb8438bf630988dd7ea8e21076e255ee0d759a
X-GitHub-Login: caniko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/paperclip-shared.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/misc/paperclip-shared.nix b/nixos/modules/services/misc/paperclip-shared.nix
index 229d7a8fa7ec..439dc92fc54e 100644
--- a/nixos/modules/services/misc/paperclip-shared.nix
+++ b/nixos/modules/services/misc/paperclip-shared.nix
@@ -333,8 +333,10 @@ in
           message = "Paperclip ${name}: embedded PostgreSQL requires database.embeddedPasswordFile.";
         }
         {
-          assertion = !(lib.hasAttrByPath [ "llm" "apiKey" ] c.settings);
-          message = "Paperclip ${name}: settings.llm.apiKey would expose a credential in the Nix store.";
+          assertion =
+            !(lib.hasAttrByPath [ "llm" "apiKey" ] c.settings)
+            && !(lib.hasAttrByPath [ "database" "connectionString" ] c.settings);
+          message = "Paperclip ${name}: LLM keys and database URLs must use runtime credentials, never store-backed settings.";
         }
         {
           assertion = lib.all validPath (
