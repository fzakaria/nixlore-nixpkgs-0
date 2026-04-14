From: "OddMagnet" <michael@bruenen.cloud>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tmuxPlugins.tmux-fzf: unstable-2023-10-24 -> unstable-2025-09-24
Date: Tue, 14 Apr 2026 14:11:09 +0000
Message-ID: <509983.patch.9192e4bce1c0@nixpkgs.nixlore.dev>
In-Reply-To: <509983@nixpkgs.nixlore.dev>
References: <509983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509983/commits/9192e4bce1c0179ec9854eac8c932551cc758d8b
X-GitHub-Login: OddMagnet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update tmux-fzf to latest upstream.

Notable changes include:
- Bundled fzf-tmux script updated with --no-tmux flag (compatibility with fzf 0.53.0+ --tmux option)
- Fix for previewing windows and panes (sainnhe/tmux-fzf#95, sainnhe/tmux-fzf#99)

Full changelog: sainnhe/tmux-fzf@d62b686...05af76d
---
 pkgs/misc/tmux-plugins/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/misc/tmux-plugins/default.nix b/pkgs/misc/tmux-plugins/default.nix
index b1f63011bbfe..4cf43164956b 100644
--- a/pkgs/misc/tmux-plugins/default.nix
+++ b/pkgs/misc/tmux-plugins/default.nix
@@ -925,12 +925,12 @@ in
   tmux-fzf = mkTmuxPlugin {
     pluginName = "tmux-fzf";
     rtpFilePath = "main.tmux";
-    version = "unstable-2023-10-24";
+    version = "unstable-2025-09-24";
     src = fetchFromGitHub {
       owner = "sainnhe";
       repo = "tmux-fzf";
-      rev = "d62b6865c0e7c956ad1f0396823a6f34cf7452a7";
-      hash = "sha256-hVkSQYvBXrkXbKc98V9hwwvFp6z7/mX1K4N3N9j4NN4=";
+      rev = "05af76daa2487575b93a4f604693b00969f19c2f";
+      hash = "sha256-ay7z0MkeDCpxdwNTKFrkxi/hUE7a5K7P7oFhfn94aLA=";
     };
     postInstall = ''
       find $target -type f -print0 | xargs -0 sed -i -e 's|fzf |${pkgs.fzf}/bin/fzf |g'
