From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/step-ca: add step-cli
Date: Thu, 23 Jul 2026 18:58:49 +0000
Message-ID: <544962.patch.3397d130bcb3@nixpkgs.nixlore.dev>
In-Reply-To: <544962@nixpkgs.nixlore.dev>
References: <544962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544962/commits/3397d130bcb37c4d089086d94be213bcdd734944
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is required for bootstrapping, configuration and interaction with the
step-ca.
---
 nixos/modules/services/security/step-ca.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/security/step-ca.nix b/nixos/modules/services/security/step-ca.nix
index 1b2169a1a560..38798d2fd60f 100644
--- a/nixos/modules/services/security/step-ca.nix
+++ b/nixos/modules/services/security/step-ca.nix
@@ -86,7 +86,12 @@ in
       systemd.packages = [ cfg.package ];
 
       # configuration file indirection is needed to support reloading
-      environment.etc."smallstep/ca.json".source = configFile;
+      environment = {
+        etc."smallstep/ca.json".source = configFile;
+        systemPackages = [
+          pkgs.step-cli
+        ];
+      };
 
       systemd.services."step-ca" = {
         wantedBy = [ "multi-user.target" ];
