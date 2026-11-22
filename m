From: "tioan" <mail@tioan.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] nixos/netbird: start the automated login on switch
Date: Sun, 22 Nov 2026 12:53:14 +0000
Message-ID: <591723.patch.9bc42ed33084@nixpkgs.nixlore.dev>
In-Reply-To: <591723@nixpkgs.nixlore.dev>
References: <591723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591723/commits/9bc42ed3308447488469f07c6668fbc360a24293
X-GitHub-Login: tioan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
---
 nixos/modules/services/networking/netbird.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/netbird.nix b/nixos/modules/services/networking/netbird.nix
index 4f4ae40677b5..3e92c06d9150 100644
--- a/nixos/modules/services/networking/netbird.nix
+++ b/nixos/modules/services/networking/netbird.nix
@@ -747,7 +747,13 @@ in
           nameValuePair "${client.service.name}-login" {
             after = [ "${client.service.name}.service" ] ++ client.login.systemdDependencies;
             requires = [ "${client.service.name}.service" ] ++ client.login.systemdDependencies;
-            wantedBy = [ "${client.service.name}.service" ];
+            # also wanted by multi-user.target, so that `switch` starts a login
+            # enabled while the client is already running; on a registered
+            # client it sees `Connected` and exits right away
+            wantedBy = [
+              "${client.service.name}.service"
+              "multi-user.target"
+            ];
 
             serviceConfig = {
               Type = "oneshot";
