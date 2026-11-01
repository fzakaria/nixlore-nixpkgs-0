From: "Kerstin Humm" <kerstin@erictapen.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/canaille: fix makeWrapperArgs
Date: Sun, 01 Nov 2026 21:32:46 +0000
Message-ID: <581947.patch.89db0613dec5@nixpkgs.nixlore.dev>
In-Reply-To: <581947@nixpkgs.nixlore.dev>
References: <581947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581947/commits/89db0613dec5598655e60b685db63ebbb82f067e
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Similar to what was done in https://github.com/NixOS/nixpkgs/pull/575801
---
 nixos/modules/services/security/canaille.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/security/canaille.nix b/nixos/modules/services/security/canaille.nix
index e41c6f227739..330be3f0c141 100644
--- a/nixos/modules/services/security/canaille.nix
+++ b/nixos/modules/services/security/canaille.nix
@@ -40,8 +40,12 @@ let
       ++ old.optional-dependencies.otp
       ++ old.optional-dependencies.sms;
     makeWrapperArgs = (old.makeWrapperArgs or [ ]) ++ [
-      "--set CANAILLE_CONFIG /etc/canaille/config.toml"
-      "--set SECRETS_DIR \"${secretsDir}\""
+      "--set"
+      "CANAILLE_CONFIG"
+      "/etc/canaille/config.toml"
+      "--set"
+      "SECRETS_DIR"
+      "\"${secretsDir}\""
     ];
   });
   inherit (finalPackage) python;
