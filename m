From: "Seong Yong-ju" <sei40kr@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] tmuxPlugins.agent-usage: init at 0.1.4
Date: Sun, 19 Apr 2026 05:44:19 +0000
Message-ID: <511310.patch.8dce695e19c4@nixpkgs.nixlore.dev>
In-Reply-To: <511310@nixpkgs.nixlore.dev>
References: <511310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511310/commits/8dce695e19c4f353e42620f1c987d99239c918d1
X-GitHub-Login: sei40kr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/tmux-plugins/default.nix            |  4 +++
 .../tmux-plugins/tmux-agent-usage/default.nix | 33 +++++++++++++++++++
 .../tmux-agent-usage/skip-auto-install.patch  | 19 +++++++++++
 3 files changed, 56 insertions(+)
 create mode 100644 pkgs/misc/tmux-plugins/tmux-agent-usage/default.nix
 create mode 100644 pkgs/misc/tmux-plugins/tmux-agent-usage/skip-auto-install.patch

diff --git a/pkgs/misc/tmux-plugins/default.nix b/pkgs/misc/tmux-plugins/default.nix
index b1f63011bbfe..c0fe10045dec 100644
--- a/pkgs/misc/tmux-plugins/default.nix
+++ b/pkgs/misc/tmux-plugins/default.nix
@@ -75,6 +75,10 @@ in
 {
   inherit mkTmuxPlugin;
 
+  agent-usage = pkgs.callPackage ./tmux-agent-usage {
+    inherit mkTmuxPlugin;
+  };
+
   battery = mkTmuxPlugin rec {
     pluginName = "battery";
     version = "2.0.0";
diff --git a/pkgs/misc/tmux-plugins/tmux-agent-usage/default.nix b/pkgs/misc/tmux-plugins/tmux-agent-usage/default.nix
new file mode 100644
index 000000000000..049a8c4fd94d
--- /dev/null
+++ b/pkgs/misc/tmux-plugins/tmux-agent-usage/default.nix
@@ -0,0 +1,33 @@
+{
+  lib,
+  mkTmuxPlugin,
+  agent-usage,
+  bash,
+  makeWrapper,
+}:
+
+mkTmuxPlugin {
+  inherit (agent-usage) version src;
+
+  pluginName = "agent-usage";
+  rtpFilePath = "plugin/tmux-agent-usage.tmux";
+
+  patches = [ ./skip-auto-install.patch ];
+
+  nativeBuildInputs = [ makeWrapper ];
+  buildInputs = [ bash ];
+
+  postInstall = ''
+    patchShebangs $target/plugin/tmux-agent-usage.tmux $target/plugin/bin/status.sh
+    wrapProgram $target/plugin/bin/status.sh \
+      --prefix PATH : ${lib.makeBinPath [ agent-usage ]}
+  '';
+
+  meta = {
+    description = "Display AI agent rate limit usage in your tmux status bar";
+    homepage = "https://github.com/raine/tmux-agent-usage";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ sei40kr ];
+    platforms = lib.platforms.unix;
+  };
+}
diff --git a/pkgs/misc/tmux-plugins/tmux-agent-usage/skip-auto-install.patch b/pkgs/misc/tmux-plugins/tmux-agent-usage/skip-auto-install.patch
new file mode 100644
index 000000000000..78cd975b288b
--- /dev/null
+++ b/pkgs/misc/tmux-plugins/tmux-agent-usage/skip-auto-install.patch
@@ -0,0 +1,19 @@
+--- a/plugin/tmux-agent-usage.tmux
++++ b/plugin/tmux-agent-usage.tmux
+@@ -1,16 +1,6 @@
+ #!/usr/bin/env bash
+ CURRENT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
+
+-# Auto-install binary if not found
+-if ! command -v agent-usage >/dev/null 2>&1; then
+-    tmux display-message "agent-usage: installing binary..."
+-    if bash "$CURRENT_DIR/../scripts/install.sh" >/dev/null 2>&1; then
+-        tmux display-message "agent-usage: installed successfully"
+-    else
+-        tmux display-message "agent-usage: install failed, see https://github.com/raine/tmux-agent-usage"
+-    fi
+-fi
+-
+ # Configurable providers: set -g @agent-usage-providers "codex claude"
+ # Defaults to "codex" if not set.
+ providers="$(tmux show-option -gqv @agent-usage-providers)"
