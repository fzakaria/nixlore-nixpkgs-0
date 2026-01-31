From: "Fernando Rodrigues" <alpha@sigmasquadron.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/16] nixos/gitea-actions-runner: remove wide with statement from options
Date: Sat, 31 Jan 2026 11:13:25 +0000
Message-ID: <485596.patch.9672c259d38f@nixpkgs.nixlore.dev>
In-Reply-To: <485596@nixpkgs.nixlore.dev>
References: <485596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485596/commits/9672c259d38f8299a7117d16b5e051154f4a4554
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Fernando Rodrigues <alpha@sigmasquadron.net>
---
 .../continuous-integration/gitea-actions-runner.nix | 13 ++++++++++++-
 1 file changed, 12 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/continuous-integration/gitea-actions-runner.nix b/nixos/modules/services/continuous-integration/gitea-actions-runner.nix
index 69d3f1cb7560..a44a329592aa 100644
--- a/nixos/modules/services/continuous-integration/gitea-actions-runner.nix
+++ b/nixos/modules/services/continuous-integration/gitea-actions-runner.nix
@@ -28,6 +28,17 @@ let
     types
     ;
 
+  inherit (types)
+    attrsOf
+    either
+    listOf
+    nullOr
+    package
+    path
+    str
+    submodule
+    ;
+
   inherit (utils)
     escapeSystemdPath
     ;
@@ -42,7 +53,7 @@ in
     sigmasquadron
   ];
 
-  options.services.gitea-actions-runner = with types; {
+  options.services.gitea-actions-runner = {
     package = mkPackageOption pkgs "gitea-actions-runner" { };
 
     instances = mkOption {
