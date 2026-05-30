From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/pangolin: disable sign up per default
Date: Sat, 30 May 2026 22:15:18 +0000
Message-ID: <526147.patch.b41a48a688bf@nixpkgs.nixlore.dev>
In-Reply-To: <526147@nixpkgs.nixlore.dev>
References: <526147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526147/commits/b41a48a688bf44302e675e1bffb6ee0d1ce03797
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Otherwise pangolin has open registration and we want to have secure defaults.

(cherry picked from commit 3aca9c4155f5f58ef39ef3dd97e7f4c456da81f0)
---
 nixos/modules/services/networking/pangolin.nix | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/networking/pangolin.nix b/nixos/modules/services/networking/pangolin.nix
index 354e496cab02..37fb0935be87 100644
--- a/nixos/modules/services/networking/pangolin.nix
+++ b/nixos/modules/services/networking/pangolin.nix
@@ -58,7 +58,10 @@ in
             internal_hostname = "localhost";
           };
           gerbil.base_endpoint = cfg.dashboardDomain;
-          flags.enable_integration_api = false;
+          flags = {
+            disable_signup_without_invite = true;
+            enable_integration_api = false;
+          };
         };
         defaultText = lib.literalExpression ''
           {
@@ -77,7 +80,10 @@ in
               internal_hostname = "localhost";
             };
             gerbil.base_endpoint = config.services.pangolin.dashboardDomain;
-            flags.disable_signup_without_invite = true;
+            flags = {
+              disable_signup_without_invite = true;
+              enable_integration_api = false;
+            };
           }
         '';
         description = ''
