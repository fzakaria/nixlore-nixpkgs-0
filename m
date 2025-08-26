From: "Emil Fresk" <emil.fresk@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kicad: fix update script's indentation
Date: Tue, 26 Aug 2025 19:04:01 +0000
Message-ID: <437227.patch.a75f042e3a84@nixpkgs.nixlore.dev>
In-Reply-To: <437227@nixpkgs.nixlore.dev>
References: <437227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437227/commits/a75f042e3a8447072d7a49009dfa4a3a6e11ba7e
X-GitHub-Login: korken89
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixes the update scripts indentation so when @r-ryantm auto updates
it won't get stuck on formatting issues.
---
 pkgs/applications/science/electronics/kicad/update.sh | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/science/electronics/kicad/update.sh b/pkgs/applications/science/electronics/kicad/update.sh
index b47e2d84b336..8bf28d8e6d47 100755
--- a/pkgs/applications/science/electronics/kicad/update.sh
+++ b/pkgs/applications/science/electronics/kicad/update.sh
@@ -1,5 +1,5 @@
 #!/usr/bin/env nix-shell
-#!nix-shell -i bash -p coreutils git nix curl jq
+#!nix-shell -i bash -p coreutils git nix curl jq nixfmt-tree
 # shellcheck shell=bash enable=all
 
 set -e
@@ -226,6 +226,7 @@ if grep '""' "${tmp}"; then
 fi
 
 mv "${tmp}" "${file}"
+treefmt "${file}"
 
 printf "\nFinished\nMoved output to %s\n\n" "${file}" >&2
 
