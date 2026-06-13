From: "DPDmancul" <davide.peressoni@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/gcr-ssh-agent: fix env SSH_AUTH_SOCK
Date: Sat, 13 Jun 2026 21:08:13 +0000
Message-ID: <531473.patch.c7398fe94d02@nixpkgs.nixlore.dev>
In-Reply-To: <531473@nixpkgs.nixlore.dev>
References: <531473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531473/commits/c7398fe94d028bc9dd350d598ffe2843f2e5e1a6
X-GitHub-Login: DPDmancul
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The SSH_AUTH_SOCK environment variable was not set, and so the ssh agent
was not invoked when needed.
This fix is inspired by nixos/modules/programs/ssh.nix (line 400).
---
 nixos/modules/services/desktops/gnome/gcr-ssh-agent.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/nixos/modules/services/desktops/gnome/gcr-ssh-agent.nix b/nixos/modules/services/desktops/gnome/gcr-ssh-agent.nix
index eb1bad3b15c4..2ef89cbbbfa4 100644
--- a/nixos/modules/services/desktops/gnome/gcr-ssh-agent.nix
+++ b/nixos/modules/services/desktops/gnome/gcr-ssh-agent.nix
@@ -45,5 +45,11 @@ in
       user.services.gcr-ssh-agent.wantedBy = [ "default.target" ];
       user.sockets.gcr-ssh-agent.wantedBy = [ "sockets.target" ];
     };
+
+    environment.extraInit = ''
+      if [ -z "$SSH_AUTH_SOCK" -a -n "$XDG_RUNTIME_DIR" ]; then
+        export SSH_AUTH_SOCK="$XDG_RUNTIME_DIR/gcr/ssh"
+      fi
+    '';
   };
 }
