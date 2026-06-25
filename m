From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] tmuxPlugins.*: set passthru.updateScript
Date: Thu, 25 Jun 2026 07:26:23 +0000
Message-ID: <535167.patch.ef628ee78fa7@nixpkgs.nixlore.dev>
In-Reply-To: <535167@nixpkgs.nixlore.dev>
References: <535167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535167/commits/ef628ee78fa7f0f28895aa19d11e6c61ddefca92
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Needed for update.nix to work.

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/misc/tmux-plugins/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/misc/tmux-plugins/default.nix b/pkgs/misc/tmux-plugins/default.nix
index 53d45a00b92c..fe68338c426c 100644
--- a/pkgs/misc/tmux-plugins/default.nix
+++ b/pkgs/misc/tmux-plugins/default.nix
@@ -4,6 +4,7 @@
   pkgs,
   stdenv,
   config,
+  nix-update-script,
 }:
 
 let
@@ -46,6 +47,8 @@ let
             strictDeps = true;
             __structuredAttrs = true;
 
+            passthru.updateScript = nix-update-script { };
+
             inherit
               pluginName
               unpackPhase
