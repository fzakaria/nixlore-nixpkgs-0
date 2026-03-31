From: "Mikalai Seva" <mikalai.seva@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] init: tmuxPlugins.smart-splits-nvim at 0-unstable-2025-03-28
Date: Tue, 31 Mar 2026 07:07:06 +0000
Message-ID: <505204.patch.e7e3e7ae39c5@nixpkgs.nixlore.dev>
In-Reply-To: <505204@nixpkgs.nixlore.dev>
References: <505204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505204/commits/e7e3e7ae39c56f61adbc97d503c85bcce3a67a9a
X-GitHub-Login: asakura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/tmux-plugins/default.nix | 26 ++++++++++++++++++++++++++
 1 file changed, 26 insertions(+)

diff --git a/pkgs/misc/tmux-plugins/default.nix b/pkgs/misc/tmux-plugins/default.nix
index c72903c8ee71..6ddddf5a8ff4 100644
--- a/pkgs/misc/tmux-plugins/default.nix
+++ b/pkgs/misc/tmux-plugins/default.nix
@@ -1203,6 +1203,32 @@ in
       maintainers = with lib.maintainers; [ szaffarano ];
     };
   };
+
+  smart-splits-nvim = mkTmuxPlugin {
+    pluginName = "smart-splits-nvim";
+    version = "0-unstable-2025-03-28";
+    rtpFilePath = "smart-splits.tmux";
+    src = pkgs.fetchFromGitHub {
+      owner = "mrjones2014";
+      repo = "smart-splits.nvim";
+      rev = "b64e778448f74d6b15db10b141b82228487ce7e7";
+      hash = "sha256-e9MkKwaMHdceFQa/wIoZS4z2GtKMH+aPfDFwnXDbUhg=";
+    };
+    meta = {
+      homepage = "https://github.com/mrjones2014/smart-splits.nvim";
+      description = "Smart, seamless, directional navigation and resizing of Neovim + terminal multiplexer splits.";
+      longDescription = ''
+        Smarter and more intuitive split pane management that
+        uses a mental model of left/right/up/down instead of
+        wider/narrower/taller/shorter for resizing. Supports
+        seamless navigation between Neovim and terminal multiplexer
+        split panes.
+      '';
+      license = lib.licenses.mit;
+      platforms = lib.platforms.unix;
+      maintainers = with lib.maintainers; [ asakura ];
+    };
+  };
 }
 // lib.optionalAttrs config.allowAliases {
   mkDerivation = throw "tmuxPlugins.mkDerivation is deprecated, use tmuxPlugins.mkTmuxPlugin instead"; # added 2021-03-14
