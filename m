From: "SchweGELBin" <abramjannikmichael06@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/mautrix-whatsapp: revert setting keys/secrets to "" from `generate`
Date: Fri, 08 Aug 2025 13:35:20 +0000
Message-ID: <432012.patch.9c936154d9e0@nixpkgs.nixlore.dev>
In-Reply-To: <432012@nixpkgs.nixlore.dev>
References: <432012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432012/commits/9c936154d9e0f0ab50348f6cad390a65df53bef8
X-GitHub-Login: SchweGELBin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/matrix/mautrix-whatsapp.nix | 7 -------
 1 file changed, 7 deletions(-)

diff --git a/nixos/modules/services/matrix/mautrix-whatsapp.nix b/nixos/modules/services/matrix/mautrix-whatsapp.nix
index c1e6c83c5ebf..560ab71dd063 100644
--- a/nixos/modules/services/matrix/mautrix-whatsapp.nix
+++ b/nixos/modules/services/matrix/mautrix-whatsapp.nix
@@ -50,13 +50,6 @@ let
       servers = { };
       secrets = { };
     };
-    # By default, the following keys/secrets are set to `generate`. This would break when the service
-    # is restarted, since the previously generated configuration will be overwritten everytime.
-    # If encryption is enabled, it's recommended to set those keys via `environmentFile`.
-    encryption.pickle_key = "";
-    provisioning.shared_secret = "";
-    public_media.signing_key = "";
-    direct_media.server_key = "";
     logging = {
       min_level = "info";
       writers = lib.singleton {
