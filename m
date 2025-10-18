From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/12] nixos/sshguard: group units under slice, unify descriptions
Date: Sat, 18 Oct 2025 17:39:51 +0000
Message-ID: <453278.patch.05f3b660ce73@nixpkgs.nixlore.dev>
In-Reply-To: <453278@nixpkgs.nixlore.dev>
References: <453278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453278/commits/05f3b660ce7371d30358c5b1193792b97d9da0b6
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/security/sshguard.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/security/sshguard.nix b/nixos/modules/services/security/sshguard.nix
index 0268aaf08804..218304c32c78 100644
--- a/nixos/modules/services/security/sshguard.nix
+++ b/nixos/modules/services/security/sshguard.nix
@@ -110,6 +110,10 @@ in
         LOGREADER="${lib.getExe' pkgs.coreutils "cat"} /run/sshguard-logger/sshguard-logger"
       '';
 
+    systemd.slices."system-sshguard" = {
+      description = "SSHGuard Intrusion Prevention Slice";
+    };
+
     systemd.services.sshguard-logger = {
       description = "SSHGuard Intrusion Prevention Log Provider";
       wantedBy = [ "sshguard.service" ];
@@ -119,6 +123,7 @@ in
       environment.LANG = "C";
 
       serviceConfig = {
+        Slice = "system-sshguard.slice";
         Type = "simple";
 
         Sockets = "sshguard-logger.socket";
@@ -159,7 +164,7 @@ in
     };
 
     systemd.services.sshguard = {
-      description = "SSHGuard brute-force attacks protection system";
+      description = "SSHGuard Intrusion Prevention System";
 
       wantedBy = [ "multi-user.target" ];
       after = [
@@ -194,6 +199,7 @@ in
       ];
 
       serviceConfig = {
+        Slice = "system-sshguard.slice";
         Type = "simple";
 
         # The sshguard ipsets must exist before we invoke
