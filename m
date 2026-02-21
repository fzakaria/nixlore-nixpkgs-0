From: "GenericNerdyUsername" <genericnerdyusername@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/ssh: ensure SSH_ASKPASS is unset instead of empty when enableAskPassword is false
Date: Sat, 21 Feb 2026 19:02:35 +0000
Message-ID: <492840.patch.de670efbe13f@nixpkgs.nixlore.dev>
In-Reply-To: <492840@nixpkgs.nixlore.dev>
References: <492840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492840/commits/de670efbe13fecbe92f1c692ae9f461e90452d97
X-GitHub-Login: GenericNerdyUsername
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

openssh assumes that if its set, it points to a valid executable. this causes openssh to try and run it instead of running a fallback executable.
---
 nixos/modules/programs/ssh.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/programs/ssh.nix b/nixos/modules/programs/ssh.nix
index f883abb2b62c..dd0f74c25c48 100644
--- a/nixos/modules/programs/ssh.nix
+++ b/nixos/modules/programs/ssh.nix
@@ -402,8 +402,10 @@ in
         export SSH_AUTH_SOCK="$XDG_RUNTIME_DIR/ssh-agent"
       fi
     '';
-
-    environment.variables.SSH_ASKPASS = lib.optionalString cfg.enableAskPassword cfg.askPassword;
+    # Cant use optionalString, as openssh assumes that if its set then it points to a valid binary instead of using a default
+    environment.variables = lib.optionalAttrs cfg.enableAskPassword {
+      SSH_ASKPASS = cfg.askPassword;
+    };
 
   };
 }
