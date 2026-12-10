From: "lennart" <lennart@cope.cool>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/weechat: Allow different terminal multiplexers
Date: Thu, 10 Dec 2026 21:17:50 +0000
Message-ID: <600502.patch.ee4962556843@nixpkgs.nixlore.dev>
In-Reply-To: <600502@nixpkgs.nixlore.dev>
References: <600502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600502/commits/ee496255684369eaa05d18c1d11da9784737b474
X-GitHub-Login: lennartmueh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

screen was the default terminal multiplexer for this WeeChat module, and
stil is. But attaching to a screen session in a tmux session may bring
up encoding problems probably due to different TERM variables.

This commit adds support for different terminal multiplexer and leaving
the descision to use screen or tmux to the user. Other terminal
multiplexer may be added as well.

This changes the default screen session name from `weechat-screen` to
just `weechat`. Also adds and changes documentation.

tmux does not need root and thus no setuid wrapper.
---
 nixos/modules/services/misc/weechat.md  | 25 ++++++++++++++++++++++++-
 nixos/modules/services/misc/weechat.nix | 20 +++++++++++++++-----
 2 files changed, 39 insertions(+), 6 deletions(-)

diff --git a/nixos/modules/services/misc/weechat.md b/nixos/modules/services/misc/weechat.md
index fb20ebe1e4db..8e9dc1195817 100644
--- a/nixos/modules/services/misc/weechat.md
+++ b/nixos/modules/services/misc/weechat.md
@@ -25,6 +25,20 @@ in the state directory `/var/lib/weechat`.
 
 ## Re-attaching to WeeChat {#module-services-weechat-reattach}
 
+You may configure in which terminal multiplexer WeeChat runs in.
+```nix
+{ ... }:
+
+{
+  # either screen, which is the default
+  services.weechat.terminal = "screen";
+  # or tmux
+  services.weechat.terminal = "tmux";
+}
+```
+
+### Using screen
+
 WeeChat runs in a screen session owned by a dedicated user. To explicitly
 allow your another user to attach to this session, the
 `screenrc` needs to be tweaked by adding
@@ -40,7 +54,16 @@ support:
 ```
 Now, the session can be re-attached like this:
 ```
-screen -x weechat/weechat-screen
+$ screen -x weechat/weechat
 ```
 
 *The session name can be changed using [services.weechat.sessionName.](options.html#opt-services.weechat.sessionName)*
+
+### Using tmux
+
+The tmux session can be re-attached like this:
+```
+$ sudo -u weechat tmux attach
+```
+
+Please note, that you will not get a login shell for the WeeChat user in this tmux session, and that tmux needs to be installed.
diff --git a/nixos/modules/services/misc/weechat.nix b/nixos/modules/services/misc/weechat.nix
index f4607cf3fa8c..9e6db9784fbb 100644
--- a/nixos/modules/services/misc/weechat.nix
+++ b/nixos/modules/services/misc/weechat.nix
@@ -20,9 +20,15 @@ in
       default = "/var/lib/weechat";
     };
 
+    terminal = lib.mkOption {
+      description = "Which terminal multiplexer to use for weechat.";
+      default = "screen";
+      type = lib.types.enum [ "screen" "tmux" ];
+    };
+
     sessionName = lib.mkOption {
-      description = "Name of the `screen` session for weechat.";
-      default = "weechat-screen";
+      description = "Name of the `screen` or `tmux` session for weechat.";
+      default = "weechat";
       type = lib.types.str;
     };
 
@@ -76,13 +82,17 @@ in
         RemainAfterExit = "yes";
       };
       script =
-        lib.mkIf (!cfg.headless)
-          "exec ${config.security.wrapperDir}/screen -Dm -S ${cfg.sessionName} ${cfg.binary} --dir ${cfg.root}";
+        lib.mkIf (!cfg.headless) (lib.mkMerge [
+          (lib.mkIf (cfg.terminal == "screen")
+          "exec ${config.security.wrapperDir}/screen -Dm -S ${cfg.sessionName} ${cfg.binary} --dir ${cfg.root}" )
+          (lib.mkIf (cfg.terminal == "tmux")
+          "exec ${lib.getExe pkgs.tmux} new-session -d -s ${cfg.sessionName} ${cfg.binary} --dir ${cfg.root}")
+        ]);
       wantedBy = [ "multi-user.target" ];
       wants = [ "network.target" ];
     };
 
-    security.wrappers.screen = lib.mkIf (!cfg.headless) {
+    security.wrappers.screen = lib.mkIf (!cfg.headless || cfg.terminal == "screen") {
       setuid = true;
       owner = "root";
       group = "root";
