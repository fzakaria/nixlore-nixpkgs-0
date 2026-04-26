From: "Ryan Horiguchi" <ryan.horiguchi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/syncthing-relay: add cert and key option
Date: Sun, 26 Apr 2026 21:58:53 +0000
Message-ID: <513794.patch.95e82728f50a@nixpkgs.nixlore.dev>
In-Reply-To: <513794@nixpkgs.nixlore.dev>
References: <513794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513794/commits/95e82728f50a78780f22e31a0f772c6fa128f32c
X-GitHub-Login: rhoriguchi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/networking/syncthing-relay.nix   | 33 +++++++++++++++++--
 1 file changed, 31 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/networking/syncthing-relay.nix b/nixos/modules/services/networking/syncthing-relay.nix
index 6f7f3eca6ea1..4635ab26cd03 100644
--- a/nixos/modules/services/networking/syncthing-relay.nix
+++ b/nixos/modules/services/networking/syncthing-relay.nix
@@ -32,6 +32,22 @@ in
   options.services.syncthing.relay = {
     enable = mkEnableOption "Syncthing relay service";
 
+    cert = mkOption {
+      type = types.nullOr types.str;
+      default = null;
+      description = ''
+        Path to the `cert.pem` file, which will be copied into `dataDirectory`.
+      '';
+    };
+
+    key = mkOption {
+      type = types.nullOr types.str;
+      default = null;
+      description = ''
+        Path to the `key.pem` file, which will be copied into `dataDirectory`.
+      '';
+    };
+
     token = mkOption {
       type = types.nullOr types.path;
       default = null;
@@ -142,14 +158,27 @@ in
         DynamicUser = true;
         StateDirectory = baseNameOf dataDirectory;
 
-        LoadCredential = optional (cfg.token != null) "token:${cfg.token}";
+        LoadCredential =
+          optional (cfg.token != null) "token:${cfg.token}"
+          ++ optional (cfg.key != null) "key:${cfg.key}"
+          ++ optional (cfg.cert != null) "cert:${cfg.cert}";
 
         Restart = "on-failure";
       };
 
+      preStart = lib.mkIf (cfg.cert != null || cfg.key != null) ''
+        install -dm700 ${dataDirectory}
+        ${optionalString (cfg.cert != null) ''
+          install -Dm644 "$CREDENTIALS_DIRECTORY/cert" ${dataDirectory}/cert.pem
+        ''}
+        ${optionalString (cfg.key != null) ''
+          install -Dm600 "$CREDENTIALS_DIRECTORY/key" ${dataDirectory}/key.pem
+        ''}
+      '';
+
       script = ''
         ${pkgs.syncthing-relay}/bin/strelaysrv \
-          ${optionalString (cfg.token != null) ''-token="$(cat $CREDENTIALS_DIRECTORY/token)"''} \
+          ${optionalString (cfg.token != null) ''-token="$(cat "$CREDENTIALS_DIRECTORY/token")"''} \
           ${concatStringsSep " " relayOptions}
       '';
     };
