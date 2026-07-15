From: "ohorsey" <152931159+ohorsey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Fix prograns/tmux.nix newSession option
Date: Wed, 15 Jul 2026 18:45:48 +0000
Message-ID: <542324.patch.fb483e6e0cc4@nixpkgs.nixlore.dev>
In-Reply-To: <542324@nixpkgs.nixlore.dev>
References: <542324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542324/commits/fb483e6e0cc432770622cfc489dcb37bbe7c6d70
X-GitHub-Login: ohorsey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

remove -s 0 from newSession option to restore intended behaviour.
---
 nixos/modules/programs/tmux.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/programs/tmux.nix b/nixos/modules/programs/tmux.nix
index 713cc69b0040..aca28a3a8145 100644
--- a/nixos/modules/programs/tmux.nix
+++ b/nixos/modules/programs/tmux.nix
@@ -30,10 +30,11 @@ let
     set  -g history-limit   ${toString cfg.historyLimit}
 
     ${optionalString cfg.newSession ''
-      # Use -A to make new-session idempotent: attach if session "0" exists,
-      # otherwise create it. This prevents duplicate sessions when multiple
+      # Use -A to make new-session idempotent: attach if tmux
+      # is running and,there is an existing session, otherwise
+      # create one.  This prevents duplicate sessions when multiple
       # configs (e.g., system and user) both enable newSession.
-      new-session -A -s 0
+      new-session -A
     ''}
 
     ${optionalString cfg.reverseSplit ''
