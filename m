From: "Dustin Sweigart" <dustin@swigg.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/step-ca: add extraArgs option for additional step-ca CLI flags
Date: Mon, 13 Jul 2026 15:09:47 +0000
Message-ID: <541493.patch.8bd1fa478dc0@nixpkgs.nixlore.dev>
In-Reply-To: <541493@nixpkgs.nixlore.dev>
References: <541493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541493/commits/8bd1fa478dc05512b6399b57eefbaed846108d4f
X-GitHub-Login: dustins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/security/step-ca.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/nixos/modules/services/security/step-ca.nix b/nixos/modules/services/security/step-ca.nix
index d92900b7220b..1fb880d067cd 100644
--- a/nixos/modules/services/security/step-ca.nix
+++ b/nixos/modules/services/security/step-ca.nix
@@ -54,6 +54,15 @@ in
           :::
         '';
       };
+      extraArgs = lib.mkOption {
+        type = lib.types.listOf lib.types.str;
+        default = [ ];
+        example = [
+          "--resolver=10.1.2.3:53"
+          "--quiet"
+        ];
+        description = "Ad-hoc command-line arguments passed to the service at startup.";
+      };
       intermediatePasswordFile = lib.mkOption {
         type = lib.types.nullOr lib.types.externalPath;
         default = null;
@@ -114,6 +123,7 @@ in
               + lib.optionalString (
                 cfg.intermediatePasswordFile != null
               ) " --password-file \${CREDENTIALS_DIRECTORY}/intermediate_password"
+              + lib.optionalString (cfg.extraArgs != [ ]) " ${lib.escapeShellArgs cfg.extraArgs}"
             )
           ];
 
