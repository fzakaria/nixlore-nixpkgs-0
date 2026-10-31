From: "Kerstin Humm" <kerstin@erictapen.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/13] nixos/canaille: fix makeWrapperArgs
Date: Sat, 31 Oct 2026 18:52:27 +0000
Message-ID: <581494.patch.9bf113136013@nixpkgs.nixlore.dev>
In-Reply-To: <581494@nixpkgs.nixlore.dev>
References: <581494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581494/commits/9bf113136013c8a2ac2d6cc7913f57e128143f22
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/security/canaille.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/security/canaille.nix b/nixos/modules/services/security/canaille.nix
index 88914a60f14f..d308aa4e2807 100644
--- a/nixos/modules/services/security/canaille.nix
+++ b/nixos/modules/services/security/canaille.nix
@@ -48,8 +48,12 @@ let
             ++ old.optional-dependencies.otp
             ++ old.optional-dependencies.sms;
           makeWrapperArgs = (old.makeWrapperArgs or [ ]) ++ [
-            "--set CANAILLE_CONFIG /etc/canaille/config.toml"
-            "--set SECRETS_DIR \"${secretsDir}\""
+            "--set"
+            "CANAILLE_CONFIG"
+            "/etc/canaille/config.toml"
+            "--set"
+            "SECRETS_DIR"
+            "\"${secretsDir}\""
           ];
         })
       );
