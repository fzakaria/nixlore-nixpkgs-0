From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tmuxPlugins.mkTmuxPlugin: enable strictDeps
Date: Tue, 27 Jan 2026 00:19:59 +0000
Message-ID: <484230.patch.7a004a6a0fc8@nixpkgs.nixlore.dev>
In-Reply-To: <484230@nixpkgs.nixlore.dev>
References: <484230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484230/commits/7a004a6a0fc8ba1411e44750dca2d36ae0e84637
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In an effort to have strictDeps = true; being the default across
nixpkgs, I do my part.

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/misc/tmux-plugins/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/misc/tmux-plugins/default.nix b/pkgs/misc/tmux-plugins/default.nix
index 3a675436029a..457e3b30f196 100644
--- a/pkgs/misc/tmux-plugins/default.nix
+++ b/pkgs/misc/tmux-plugins/default.nix
@@ -43,6 +43,8 @@ let
           // {
             pname = namePrefix + pluginName;
 
+            strictDeps = true;
+
             inherit
               pluginName
               unpackPhase
