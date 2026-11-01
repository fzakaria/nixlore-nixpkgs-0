From: "eymeric" <hatchchien@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/10] nixos/mautrix: clarify pickle key migration errors
Date: Sun, 01 Nov 2026 14:10:15 +0000
Message-ID: <581772.patch.c7e0ac60b85a@nixpkgs.nixlore.dev>
In-Reply-To: <581772@nixpkgs.nixlore.dev>
References: <581772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581772/commits/c7e0ac60b85a0321c0039d653b3f37f8f1717925
X-GitHub-Login: hatch01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenCode (GPT-6.2 Sol)
---
 nixos/modules/services/matrix/mautrix/common.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/matrix/mautrix/common.nix b/nixos/modules/services/matrix/mautrix/common.nix
index e5504bf8be46..deababcd9c37 100644
--- a/nixos/modules/services/matrix/mautrix/common.nix
+++ b/nixos/modules/services/matrix/mautrix/common.nix
@@ -481,7 +481,14 @@ let
                 "generate"
               ])
             );
-          message = "${optionPath}: encrypted bridges require a persistent settings.encryption.pickle_key. Reference a secret from environmentFiles; for an existing database, reuse the original key.";
+          message =
+            "${optionPath}: encrypted bridges require a persistent settings.encryption.pickle_key. Reference a secret from environmentFiles; for an existing database, reuse the original key."
+            +
+              lib.optionalString (registrationName == "meta")
+                " If this instance used the old Meta module default, reuse \"mautrix.bridge.e2ee\" for that existing database only."
+            +
+              lib.optionalString (registrationName == "telegram")
+                " If you migrated from Python, use the key in the configuration written by the intermediate Go release.";
         }
         {
           assertion = builtins.match "[a-zA-Z0-9_-]+" unit != null && builtins.stringLength unit <= 31;
