From: "Bernardo Meurer Costa" <beme@anthropic.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/tmux: use idempotent new-session to avoid duplicate sessions
Date: Sat, 06 Dec 2025 06:08:20 +0000
Message-ID: <468337.patch.b3b1a8537051@nixpkgs.nixlore.dev>
In-Reply-To: <468337@nixpkgs.nixlore.dev>
References: <468337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468337/commits/b3b1a85370516b5cdf386a2f90a85f852e0ce3bb
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When both NixOS programs.tmux and home-manager tmux configs set
newSession = true, tmux would create two sessions on startup since
both /etc/tmux.conf and ~/.config/tmux/tmux.conf contain the
new-session command.

Change new-session to new-session -A -s 0, which attaches to session
"0" if it exists, otherwise creates it. This makes the command
idempotent so multiple configs can safely enable newSession.
---
 nixos/modules/programs/tmux.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/programs/tmux.nix b/nixos/modules/programs/tmux.nix
index 0fcf75d75c1a..713cc69b0040 100644
--- a/nixos/modules/programs/tmux.nix
+++ b/nixos/modules/programs/tmux.nix
@@ -29,7 +29,12 @@ let
     setw -g pane-base-index ${toString cfg.baseIndex}
     set  -g history-limit   ${toString cfg.historyLimit}
 
-    ${optionalString cfg.newSession "new-session"}
+    ${optionalString cfg.newSession ''
+      # Use -A to make new-session idempotent: attach if session "0" exists,
+      # otherwise create it. This prevents duplicate sessions when multiple
+      # configs (e.g., system and user) both enable newSession.
+      new-session -A -s 0
+    ''}
 
     ${optionalString cfg.reverseSplit ''
       bind v split-window -h
