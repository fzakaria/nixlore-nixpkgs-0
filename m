From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tmuxPlugns.*: set hydraPlatforms = [ ];
Date: Mon, 06 Jul 2026 03:24:17 +0000
Message-ID: <538855.patch.504cf96fd0d7@nixpkgs.nixlore.dev>
In-Reply-To: <538855@nixpkgs.nixlore.dev>
References: <538855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538855/commits/504cf96fd0d795039760a0d4c90de42e5d90b0c0
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These builds are quite inexpensive and there isn't really a point in
them being built on Hydra.

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/misc/tmux-plugins/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/misc/tmux-plugins/default.nix b/pkgs/misc/tmux-plugins/default.nix
index 3ee51f489581..b4a579da66bd 100644
--- a/pkgs/misc/tmux-plugins/default.nix
+++ b/pkgs/misc/tmux-plugins/default.nix
@@ -71,6 +71,8 @@ let
 
               runHook postInstall
             '';
+
+            meta.hydraPlatforms = [ ];
           }
         )
       );
