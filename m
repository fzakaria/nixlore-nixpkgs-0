From: "Mutasem-mk4" <140179052+Mutasem-mk4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/8] nixos/ttyd: migrate to security.artifacts for password management
Date: Wed, 13 May 2026 02:20:53 +0000
Message-ID: <519619.patch.672184d8170d@nixpkgs.nixlore.dev>
In-Reply-To: <519619@nixpkgs.nixlore.dev>
References: <519619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519619/commits/672184d8170d72c54ad7f20b813b9b5f2d847676
X-GitHub-Login: Mutasem-mk4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-servers/ttyd.nix | 33 ++++++++++++++++++---
 1 file changed, 29 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/services/web-servers/ttyd.nix b/nixos/modules/services/web-servers/ttyd.nix
index eb3c2b918ec2..b0ba8103d410 100644
--- a/nixos/modules/services/web-servers/ttyd.nix
+++ b/nixos/modules/services/web-servers/ttyd.nix
@@ -113,6 +113,16 @@ in
           File containing the password to use for basic http authentication.
           For insecurely putting the password in the globally readable store use
           `pkgs.writeText "ttydpw" "MyPassword"`.
+          Deprecated: use passwordArtifact instead.
+        '';
+      };
+
+      passwordArtifact = mkOption {
+        type = types.nullOr types.str;
+        default = null;
+        description = ''
+          Name of the `security.artifacts` secret to use for basic http authentication.
+          This integrates natively with the backend-agnostic secret management.
         '';
       };
 
@@ -249,8 +259,12 @@ in
         message = "Cannot set both interface and socket for ttyd.";
       }
       {
-        assertion = (cfg.username != null) == (cfg.passwordFile != null);
-        message = "Need to set both username and passwordFile for ttyd";
+        assertion = (cfg.username != null) == (cfg.passwordFile != null || cfg.passwordArtifact != null);
+        message = "Need to set both username and either passwordFile or passwordArtifact for ttyd";
+      }
+      {
+        assertion = !(cfg.passwordFile != null && cfg.passwordArtifact != null);
+        message = "Cannot set both passwordFile and passwordArtifact.";
       }
     ];
 
@@ -259,6 +273,9 @@ in
 
       wantedBy = [ "multi-user.target" ];
 
+      wants = lib.optional (cfg.passwordArtifact != null) "nixos-artifacts-secrets.target";
+      after = lib.optional (cfg.passwordArtifact != null) "nixos-artifacts-secrets.target";
+
       serviceConfig = {
         User = cfg.user;
         LoadCredential = lib.optionalString (
@@ -267,9 +284,17 @@ in
       };
 
       script =
-        if cfg.passwordFile != null then
+        let
+          pwPath = if cfg.passwordArtifact != null
+                   then let artifact = config.security.artifacts.secrets.${cfg.passwordArtifact};
+                        in if artifact.path != null then artifact.path else "/run/secrets/${cfg.passwordArtifact}"
+                   else if cfg.passwordFile != null
+                   then "$CREDENTIALS_DIRECTORY/TTYD_PASSWORD_FILE"
+                   else null;
+        in
+        if pwPath != null then
           ''
-            PASSWORD=$(cat "$CREDENTIALS_DIRECTORY/TTYD_PASSWORD_FILE")
+            PASSWORD=$(cat "${pwPath}")
             ${pkgs.ttyd}/bin/ttyd ${lib.escapeShellArgs args} \
               --credential ${lib.escapeShellArg cfg.username}:"$PASSWORD" \
               ${cfg.entrypoint}
