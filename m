From: "dokkodo1" <callum.dokkodo@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] tmuxPlugins.tmux-powerkit: init at 5.12.0
Date: Tue, 13 Jan 2026 19:18:17 +0000
Message-ID: <479787.patch.5056c30628aa@nixpkgs.nixlore.dev>
In-Reply-To: <479787@nixpkgs.nixlore.dev>
References: <479787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479787/commits/5056c30628aa6ccf7a6654deed3f2255f7470deb
X-GitHub-Login: dokkodo1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/tmux-plugins/default.nix | 24 ++++++++++++++++++++++++
 1 file changed, 24 insertions(+)

diff --git a/pkgs/misc/tmux-plugins/default.nix b/pkgs/misc/tmux-plugins/default.nix
index 3a675436029a..c7672092617b 100644
--- a/pkgs/misc/tmux-plugins/default.nix
+++ b/pkgs/misc/tmux-plugins/default.nix
@@ -1183,6 +1183,30 @@ in
     };
   };
 
+  tmux-powerkit = mkTmuxPlugin rec {
+    pluginName = "tmux-powerkit";
+    rtpFilePath = "tmux-powerkit.tmux";
+    version = "5.12.0";
+    src = fetchFromGitHub {
+      owner = "fabioluciano";
+      repo = "tmux-powerkit";
+      tag = "v${version}";
+      hash = "sha256-RIgU4200z8wJNXfxHKbkfrn5MuG1KpxNwlBvXrrtL5s=";
+    };
+    meta = {
+      homepage = "https://github.com/fabioluciano/tmux-powerkit";
+      description = "The Ultimate tmux Status Bar Framework";
+      longDescription = ''
+        A comprehensive status bar framework for tmux with 42 production-ready plugins,
+        37 themes with 61 variants, and 9 separator styles. Features smart caching
+        with Stale-While-Revalidate lazy loading.
+      '';
+      license = lib.licenses.mit;
+      platforms = lib.platforms.unix;
+      maintainers = with lib.maintainers; [ dokkodo ];
+    };
+  };
+
   tmux-toggle-popup = mkTmuxPlugin rec {
     pluginName = "tmux-toggle-popup";
     rtpFilePath = "toggle-popup.tmux";
