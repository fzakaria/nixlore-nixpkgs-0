From: "Igor Pashev" <pashev.igor@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/bash: Reset title bar only for interactive shells
Date: Mon, 18 May 2026 19:41:13 +0000
Message-ID: <521688.patch.4a1f040c8c95@nixpkgs.nixlore.dev>
In-Reply-To: <521688@nixpkgs.nixlore.dev>
References: <521688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521688/commits/4a1f040c8c95e9dfd8c5652b926a44993c230402
X-GitHub-Login: ip1981
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

printf '\e]0;\a' breaks Vagrant,
See https://github.com/NixOS/nixpkgs/issues/521679

Signed-off-by: Igor Pashev <pashev.igor@gmail.com>
---
 nixos/modules/programs/bash/bash.nix | 16 ++++++++++++++--
 1 file changed, 14 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/programs/bash/bash.nix b/nixos/modules/programs/bash/bash.nix
index 526f89a00c6a..a3f87c2afbe4 100644
--- a/nixos/modules/programs/bash/bash.nix
+++ b/nixos/modules/programs/bash/bash.nix
@@ -107,16 +107,24 @@ in
       };
 
       logout = lib.mkOption {
+        default = "";
+        description = ''
+          Shell script code called during bash shell logout.
+        '';
+        type = lib.types.lines;
+      };
+
+      interactiveLogout = lib.mkOption {
         # Reset the title bar when logging out.  This protects against a remote
         # NixOS system clobbering your local terminal's title bar when you SSH
         # into the remote NixOS system and then log out.
         #
         # For more details, see: https://superuser.com/a/339946
         default = ''
-          printf '\e]0;\a'
+          printf '\e]0;\a' >&2
         '';
         description = ''
-          Shell script code called during login bash shell logout.
+          Shell script code called during interactive bash shell logout.
         '';
         type = lib.types.lines;
       };
@@ -211,6 +219,10 @@ in
 
       ${cfg.logout}
 
+      if [ -n "$PS1" ]; then
+        ${cfg.interactiveLogout}
+      fi
+
       # Read system-wide modifications.
       if test -f /etc/bash_logout.local; then
           . /etc/bash_logout.local
