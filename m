From: "novalkun" <novalkun@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/tests/atuin-programs: fix test
Date: Sun, 11 Oct 2026 03:29:42 +0000
Message-ID: <572677.patch.8aa2baf1af6c@nixpkgs.nixlore.dev>
In-Reply-To: <572677@nixpkgs.nixlore.dev>
References: <572677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572677/commits/8aa2baf1af6ca99131c979cbdadad7a08e2ca69a
X-GitHub-Login: novalkun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The test has never passed:

- `atuin init bash` returns false in non-interactive shells and when it
  has already been sourced, which the module does from /etc/bashrc in
  interactive shells. Test it in an interactive shell without bashrc.
- root has no running user manager, so querying its user units fails.
  Enable lingering for root first.

Assisted-by: Claude Code (Claude Opus 5.5)
---
 nixos/tests/atuin-programs.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/nixos/tests/atuin-programs.nix b/nixos/tests/atuin-programs.nix
index 14477bae9b08..821a963205e7 100644
--- a/nixos/tests/atuin-programs.nix
+++ b/nixos/tests/atuin-programs.nix
@@ -26,7 +26,8 @@
     machine.succeed("atuin --version")
 
     # Check shell integration - verify the init scripts can be sourced without error
-    machine.succeed("bash -c 'eval \"$(atuin init bash)\"'")
+    # bash init only runs in interactive shells; skip bashrc, which already sources it
+    machine.succeed("bash --norc -ic 'eval \"$(atuin init bash)\"'")
     machine.succeed("zsh -c 'eval \"$(atuin init zsh)\"'")
     machine.succeed("fish -c 'atuin init fish | source'")
 
@@ -34,6 +35,8 @@
     machine.succeed("grep -q 'auto_sync = false' /etc/atuin/config.toml")
 
     # Verify daemon socket unit is enabled
-    machine.succeed("systemctl --user --machine=root@ is-enabled atuin-daemon.socket")
+    # needs a running user manager for root
+    machine.succeed("loginctl enable-linger root")
+    machine.wait_until_succeeds("systemctl --user --machine=root@ is-enabled atuin-daemon.socket")
   '';
 }
