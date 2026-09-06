From: "VykosMolt" <illjaesterhazy@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/cosmic-greeter: set the session type for autologin
Date: Sun, 06 Sep 2026 20:04:06 +0000
Message-ID: <560663.patch.84186cdc401a@nixpkgs.nixlore.dev>
In-Reply-To: <560663@nixpkgs.nixlore.dev>
References: <560663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560663/commits/84186cdc401a0d95c4b1f135dfa3e008598024d7
X-GitHub-Login: VykosMolt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

greetd starts the autologin session on a tty, so pam_systemd exports
XDG_SESSION_TYPE=tty and start-cosmic keeps it. Pass wayland the way
cosmic-greeter does for a normal login.

Fixes #557915

Assisted-by: Claude Code (Claude Fable 5.1)
Co-Authored-By: Claude Fable 5.1 <noreply@anthropic.com>
Claude-Session: https://claude.ai/code/session_017BRSfkVqsVtFHCs43Yo2KF
---
 nixos/modules/services/display-managers/cosmic-greeter.nix | 3 ++-
 nixos/tests/cosmic/default.nix                             | 3 +++
 2 files changed, 5 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/display-managers/cosmic-greeter.nix b/nixos/modules/services/display-managers/cosmic-greeter.nix
index cc5df6c9ac36..9c19f2581b2c 100644
--- a/nixos/modules/services/display-managers/cosmic-greeter.nix
+++ b/nixos/modules/services/display-managers/cosmic-greeter.nix
@@ -39,7 +39,8 @@ in
         };
         initial_session = lib.mkIf (cfgAutoLogin.enable && (cfgAutoLogin.user != null)) {
           user = cfgAutoLogin.user;
-          command = ''${lib.getExe' pkgs.coreutils "env"} XCURSOR_THEME="''${XCURSOR_THEME:-Pop}" systemd-cat -t cosmic-session ${lib.getExe' pkgs.cosmic-session "start-cosmic"}'';
+          # greetd starts this on a tty, so set the session type the greeter would pass.
+          command = ''${lib.getExe' pkgs.coreutils "env"} XCURSOR_THEME="''${XCURSOR_THEME:-Pop}" XDG_SESSION_TYPE=wayland systemd-cat -t cosmic-session ${lib.getExe' pkgs.cosmic-session "start-cosmic"}'';
         };
       };
     };
diff --git a/nixos/tests/cosmic/default.nix b/nixos/tests/cosmic/default.nix
index 3b6dce9f55a4..7de6ce44d29e 100644
--- a/nixos/tests/cosmic/default.nix
+++ b/nixos/tests/cosmic/default.nix
@@ -141,6 +141,9 @@ in
           # soon as it starts.
           machine.wait_for_file("${logFilePath}.log", timeout=120)
 
+      with subtest("session type is wayland"):
+          machine.succeed("grep -z '^XDG_SESSION_TYPE=wayland$' /proc/$(pgrep -o -u ${user.name} -x cosmic-session)/environ")
+
       exit_code = 0
       try:
           machine.wait_for_file("${logFilePath}.done", timeout=700)
