From: "r-vdp" <ramses@well-founded.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos-rebuild-ng: fix terminal corruption from background journalctl
Date: Wed, 11 Mar 2026 10:50:36 +0000
Message-ID: <498801.patch.d50d8b11fa33@nixpkgs.nixlore.dev>
In-Reply-To: <498801@nixpkgs.nixlore.dev>
References: <498801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498801/commits/d50d8b11fa336c928dc9874b110adb0a0c61be6e
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

run_wrapper_bg left stdin inherited from the parent terminal, allowing
journalctl to interfere with terminal state. Redirect stdin to
/dev/null since the background process doesn't need terminal input.

Also wait for the journalctl process after terminating it, so it has a
chance to clean up before the parent continues. Without this,
journalctl could be mid-write to the terminal when killed, leaving it
in a broken state.

Regression from #463029.
---
 pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/nix.py     | 1 +
 pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/process.py | 2 +-
 2 files changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/nix.py b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/nix.py
index 03c9e9fe5b7b..267df213686f 100644
--- a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/nix.py
+++ b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/nix.py
@@ -740,6 +740,7 @@ def _run_action_with_systemd(
         raise
     finally:
         journalctl.terminate()
+        journalctl.wait()
 
 
 def switch_to_configuration(
diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/process.py b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/process.py
index aa32a20a7fac..e78294574d9f 100644
--- a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/process.py
+++ b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/process.py
@@ -210,7 +210,7 @@ def run_wrapper_bg(
     if process_input:
         stdin = subprocess.PIPE
     else:
-        stdin = None
+        stdin = subprocess.DEVNULL
 
     r = subprocess.Popen(
         final_args,
