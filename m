From: "Silvio Ankermann" <silvio@booq.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/mautrix-whatsapp, nixos/mautrix-signal: remove default values for secrets
Date: Mon, 12 Jan 2026 00:09:35 +0000
Message-ID: <479184.patch.b227a1e59d9a@nixpkgs.nixlore.dev>
In-Reply-To: <479184@nixpkgs.nixlore.dev>
References: <479184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479184/commits/b227a1e59d9af5ff0513e298e989687291c2ae29
X-GitHub-Login: Lykos153
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The latest versions of mautrix-signal and mautrix-whatsapp allow to set
options via environment variables, but the YAML config takes precedence.
That's why the current default values of "" prevents them from being set
via the environment.
---
 nixos/modules/services/matrix/mautrix-signal.nix   | 7 -------
 nixos/modules/services/matrix/mautrix-whatsapp.nix | 7 -------
 2 files changed, 14 deletions(-)

diff --git a/nixos/modules/services/matrix/mautrix-signal.nix b/nixos/modules/services/matrix/mautrix-signal.nix
index eca0ecdf1a9a..702c70f47321 100644
--- a/nixos/modules/services/matrix/mautrix-signal.nix
+++ b/nixos/modules/services/matrix/mautrix-signal.nix
@@ -46,13 +46,6 @@ let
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
