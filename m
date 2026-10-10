From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/forgejo: make sshd pass GIT_PROTOCOL only to forgejo user
Date: Sat, 10 Oct 2026 01:33:23 +0000
Message-ID: <572311.patch.a3de62692de0@nixpkgs.nixlore.dev>
In-Reply-To: <572311@nixpkgs.nixlore.dev>
References: <572311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572311/commits/a3de62692de023d9eb262b5f14bd2727f1d31ba6
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/forgejo.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/misc/forgejo.nix b/nixos/modules/services/misc/forgejo.nix
index 5ed68d6df619..a1d01f8db214 100644
--- a/nixos/modules/services/misc/forgejo.nix
+++ b/nixos/modules/services/misc/forgejo.nix
@@ -801,9 +801,11 @@ in
       // lib.listToAttrs (map (e: lib.nameValuePair e.env "%d/${e.env}") secrets);
     };
 
-    services.openssh.settings.AcceptEnv = mkIf (!cfg.settings.server.START_SSH_SERVER or false) [
-      "GIT_PROTOCOL"
-    ];
+    services.openssh.extraConfig = mkIf (!cfg.settings.server.START_SSH_SERVER or false) ''
+      Match User ${cfg.user}
+        AcceptEnv GIT_PROTOCOL
+      Match All
+    '';
 
     users.users = mkIf (cfg.user == "forgejo") {
       forgejo = {
