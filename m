From: "Fernando Rodrigues" <alpha@sigmasquadron.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/16] nixos/gitea-actions-runner: use lib functions consistently
Date: Sat, 31 Jan 2026 11:13:22 +0000
Message-ID: <485596.patch.717e8437dbb0@nixpkgs.nixlore.dev>
In-Reply-To: <485596@nixpkgs.nixlore.dev>
References: <485596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485596/commits/717e8437dbb0d68c8808e576160da835907a2a6a
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This removes two functions called using `lib.*` instead of from the inherit header.

Signed-off-by: Fernando Rodrigues <alpha@sigmasquadron.net>
---
 .../services/continuous-integration/gitea-actions-runner.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/continuous-integration/gitea-actions-runner.nix b/nixos/modules/services/continuous-integration/gitea-actions-runner.nix
index 58bc2d6664c3..9adac752f224 100644
--- a/nixos/modules/services/continuous-integration/gitea-actions-runner.nix
+++ b/nixos/modules/services/continuous-integration/gitea-actions-runner.nix
@@ -15,6 +15,7 @@ let
     hasInfix
     hasSuffix
     literalExpression
+    maintainers
     mapAttrs'
     mkEnableOption
     mkIf
@@ -36,7 +37,7 @@ let
   settingsFormat = pkgs.formats.yaml { };
 in
 {
-  meta.maintainers = with lib.maintainers; [
+  meta.maintainers = with maintainers; [
     hexa
   ];
 
@@ -227,7 +228,7 @@ in
                   [
                     coreutils
                   ]
-                  ++ lib.optionals wantsHost instance.hostPackages;
+                  ++ optionals wantsHost instance.hostPackages;
                 serviceConfig = {
                   DynamicUser = true;
                   User = "gitea-runner";
