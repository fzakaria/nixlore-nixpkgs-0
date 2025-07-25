From: =?utf-8?q?Sebasti=C3=A1n_Zaffarano?= <sebas@zaffarano.com.ar>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] tmuxPlugins.tmux-toggle-popup: init at 0.4.2
Date: Fri, 25 Jul 2025 11:43:15 +0000
Message-ID: <428294.patch.55c52f46441f@nixpkgs.nixlore.dev>
In-Reply-To: <428294@nixpkgs.nixlore.dev>
References: <428294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428294/commits/55c52f46441f35ea037360f94a2d4fe99190be82
X-GitHub-Login: szaffarano
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/tmux-plugins/default.nix | 19 +++++++++++++++++++
 1 file changed, 19 insertions(+)

diff --git a/pkgs/misc/tmux-plugins/default.nix b/pkgs/misc/tmux-plugins/default.nix
index f3516f8dbf1a..feda82ed2491 100644
--- a/pkgs/misc/tmux-plugins/default.nix
+++ b/pkgs/misc/tmux-plugins/default.nix
@@ -1057,6 +1057,25 @@ in
       maintainers = with maintainers; [ o0th ];
     };
   };
+
+  tmux-toggle-popup = mkTmuxPlugin rec {
+    pluginName = "tmux-toggle-popup";
+    rtpFilePath = "toggle-popup.tmux";
+    version = "0.4.2";
+    src = fetchFromGitHub {
+      owner = "loichyan";
+      repo = "tmux-toggle-popup";
+      tag = "v${version}";
+      hash = "sha256-dlCUK+yrBkY0DnKoj/s9dJ6yITBMfWMgw3wnwzuxim4=";
+    };
+    meta = with lib; {
+      homepage = "https://github.com/loichyan/tmux-toggle-popup";
+      description = "Handy plugin to create toggleable popups";
+      license = licenses.mit;
+      platforms = platforms.unix;
+      maintainers = with maintainers; [ szaffarano ];
+    };
+  };
 }
 // lib.optionalAttrs config.allowAliases {
   mkDerivation = throw "tmuxPlugins.mkDerivation is deprecated, use tmuxPlugins.mkTmuxPlugin instead"; # added 2021-03-14
