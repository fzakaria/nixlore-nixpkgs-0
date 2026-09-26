From: "archandanime" <36922812+archandanime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/nixos-install: define log() for missing argument errors
Date: Sat, 26 Sep 2026 13:35:43 +0000
Message-ID: <567160.patch.4b31ec927bd3@nixpkgs.nixlore.dev>
In-Reply-To: <567160@nixpkgs.nixlore.dev>
References: <567160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567160/commits/4b31ec927bd3242d6390908ca41a7966a760b537
X-GitHub-Login: archandanime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When `nixos-install` is invoked with `--file`/`-f` or `--attr`/`-A`
without a corresponding argument, the script attempts to call `log`:

$ nixos-install -f
/run/current-system/sw/bin/nixos-install: line 52: log: command not found

Because `set -e` is active, the script aborts immediately with a
secondary shell command error rather than rendering the intended
diagnostic message.
---
 pkgs/by-name/ni/nixos-install/nixos-install.sh | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/ni/nixos-install/nixos-install.sh b/pkgs/by-name/ni/nixos-install/nixos-install.sh
index 18e634abdcc8..d0bf5c5084e0 100755
--- a/pkgs/by-name/ni/nixos-install/nixos-install.sh
+++ b/pkgs/by-name/ni/nixos-install/nixos-install.sh
@@ -9,6 +9,10 @@ export PATH=@path@:$PATH
 # Ensure a consistent umask.
 umask 0022
 
+log() {
+    echo "$@" >&2
+}
+
 # Parse the command line for the -I flag
 extraBuildFlags=()
 flakeFlags=()
