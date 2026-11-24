From: =?utf-8?q?Bj=C3=B8rn_Forsman?= <bjorn.forsman@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/gcr-ssh-agent: fix usage over ssh
Date: Tue, 24 Nov 2026 20:25:44 +0000
Message-ID: <592697.patch.4e4935963b16@nixpkgs.nixlore.dev>
In-Reply-To: <592697@nixpkgs.nixlore.dev>
References: <592697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592697/commits/4e4935963b16dce45d8ccadebcdd5590ed8d7c53
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Explicitly set SSH_AUTH_SOCK to the gcr-ssh-agent socket, if not set
before. This fixes usage over ssh, or other logins that do not inherit
the systemd user environment.
---
 nixos/modules/services/desktops/gnome/gcr-ssh-agent.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/nixos/modules/services/desktops/gnome/gcr-ssh-agent.nix b/nixos/modules/services/desktops/gnome/gcr-ssh-agent.nix
index eb1bad3b15c4..db498847fb67 100644
--- a/nixos/modules/services/desktops/gnome/gcr-ssh-agent.nix
+++ b/nixos/modules/services/desktops/gnome/gcr-ssh-agent.nix
@@ -40,6 +40,14 @@ in
         These options conflict because only one SSH agent can be installed at a time.'';
     };
 
+    environment.extraInit = ''
+      # For non-graphical logins. (Or, any login not inheriting the systemd
+      # user environment.)
+      if [ -z "$SSH_AUTH_SOCK" ] && [ -n "$XDG_RUNTIME_DIR" ]; then
+        export SSH_AUTH_SOCK="$XDG_RUNTIME_DIR/gcr/ssh"
+      fi
+    '';
+
     systemd = {
       packages = [ cfg.package ];
       user.services.gcr-ssh-agent.wantedBy = [ "default.target" ];
