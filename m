From: "Lin Xianyi" <iynaix@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/noctalia-greeter: support autologin
Date: Mon, 07 Sep 2026 06:19:53 +0000
Message-ID: <560780.patch.477a86df848b@nixpkgs.nixlore.dev>
In-Reply-To: <560780@nixpkgs.nixlore.dev>
References: <560780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560780/commits/477a86df848b03eef447a06f0fd505ed2f10375d
X-GitHub-Login: iynaix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../display-managers/noctalia-greeter.nix     | 56 ++++++++++++++++++-
 1 file changed, 55 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/display-managers/noctalia-greeter.nix b/nixos/modules/services/display-managers/noctalia-greeter.nix
index 0dc90697b376..0b8d7cbfaf62 100644
--- a/nixos/modules/services/display-managers/noctalia-greeter.nix
+++ b/nixos/modules/services/display-managers/noctalia-greeter.nix
@@ -12,6 +12,7 @@ let
   inherit (lib)
     all
     escapeShellArgs
+    getExe
     getExe'
     maintainers
     mkAfter
@@ -27,6 +28,46 @@ let
     listOf
     str
     ;
+
+  cfgAutoLogin = config.services.displayManager.autoLogin;
+  sessionData = config.services.displayManager.sessionData;
+
+  autoLoginCommand =
+    pkgs.runCommand "noctalia-greeter-autologin-command"
+      {
+        nativeBuildInputs = [
+          pkgs.gnugrep
+          pkgs.coreutils
+        ];
+      }
+      ''
+        set -euo pipefail
+
+        session="${sessionData.autologinSession}"
+        sessionFile="${sessionData.desktops}/share/wayland-sessions/$session.desktop"
+
+        if [ -f "$sessionFile" ]; then
+            command="$(grep -m1 '^Exec=' "$sessionFile" | cut -d= -f2- || true)"
+            desktopNames="$(grep -m1 '^DesktopNames=' "$sessionFile" | cut -d= -f2- || true)"
+
+            if [ -n "$command" ]; then
+                envPrefix="env XDG_SESSION_TYPE=wayland"
+
+                if [ -n "$desktopNames" ]; then
+                    desktopNames="''${desktopNames%;}"
+                    desktopNames="''${desktopNames//;/:}"
+
+                    envPrefix="$envPrefix XDG_CURRENT_DESKTOP=$desktopNames XDG_SESSION_DESKTOP=''${desktopNames%%:*}"
+                fi
+
+                printf '%s\n' "$envPrefix $command" >"$out"
+                exit 0
+            fi
+        fi
+
+        echo "noctalia-greeter autologin: could not resolve Exec for session '$session'" >&2
+        exit 1
+      '';
 in
 {
   options.services.displayManager.noctalia-greeter = {
@@ -109,6 +150,13 @@ in
           assertion = all (name: builtins.hasAttr name config.users.users) cfg.passwordlessSyncUsers;
           message = "noctalia-greeter: every passwordless sync user must be a configured user.";
         }
+        {
+          assertion = cfgAutoLogin.enable -> sessionData.autologinSession != null;
+          message = ''
+            noctalia-greeter auto-login requires services.displayManager.defaultSession to be set,
+            or at least one session in services.displayManager.sessionPackages.
+          '';
+        }
       ];
 
       services.displayManager.noctalia-greeter.settings.cursor = mkIf (cfg.cursorTheme.package != null) {
@@ -134,7 +182,13 @@ in
 
       services.greetd = {
         enable = mkDefault true;
-        settings.default_session.command = mkDefault "${getExe' cfg.package "noctalia-greeter-session"} ${escapeShellArgs cfg.extraArgs}";
+        settings = {
+          default_session.command = mkDefault "${getExe' cfg.package "noctalia-greeter-session"} ${escapeShellArgs cfg.extraArgs}";
+          initial_session = mkIf (cfgAutoLogin.enable && (cfgAutoLogin.user != null)) {
+            inherit (cfgAutoLogin) user;
+            command = ''${getExe pkgs.bash} -lc "${config.systemd.package}/bin/systemd-cat $(<${autoLoginCommand})"'';
+          };
+        };
       };
 
       services.accounts-daemon.enable = mkDefault true;
