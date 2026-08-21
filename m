From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] tmuxPlugins.dracula: use fixed-point arguments
Date: Fri, 21 Aug 2026 04:49:35 +0000
Message-ID: <554924.patch.84e031604fb3@nixpkgs.nixlore.dev>
In-Reply-To: <554924@nixpkgs.nixlore.dev>
References: <554924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554924/commits/84e031604fb37b3ca4f264eeced7b9056f7d2697
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/misc/tmux-plugins/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/misc/tmux-plugins/default.nix b/pkgs/misc/tmux-plugins/default.nix
index 82069e1b2e05..1ff420703d25 100644
--- a/pkgs/misc/tmux-plugins/default.nix
+++ b/pkgs/misc/tmux-plugins/default.nix
@@ -227,25 +227,25 @@ in
     };
   };
 
-  dracula = mkTmuxPlugin rec {
+  dracula = mkTmuxPlugin (finalAttrs: {
     pluginName = "dracula";
     version = "3.3.1";
     src = fetchFromGitHub {
       owner = "dracula";
       repo = "tmux";
-      tag = "v${version}";
+      tag = "v${finalAttrs.version}";
       hash = "sha256-UFK0PJFgGIBdpjuSn3stAJ7z73FgEj0yK6F+ETRQ5f4=";
     };
     meta = {
       homepage = "https://draculatheme.com/tmux";
       downloadPage = "https://github.com/dracula/tmux";
       description = "Feature packed Dracula theme for tmux";
-      changelog = "https://github.com/dracula/tmux/releases/tag/v${version}/CHANGELOG.md";
+      changelog = "https://github.com/dracula/tmux/releases/tag/v${finalAttrs.version}/CHANGELOG.md";
       license = lib.licenses.mit;
       platforms = lib.platforms.unix;
       maintainers = with lib.maintainers; [ ethancedwards8 ];
     };
-  };
+  });
 
   dotbar = mkTmuxPlugin rec {
     pluginName = "dotbar";
