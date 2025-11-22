From: "Eman Resu" <78693624+quatquatt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos-rebuild: add `-F` convenience flag for `--flake`
Date: Sat, 22 Nov 2025 19:10:50 +0000
Message-ID: <464073.patch.c1a536f34d1a@nixpkgs.nixlore.dev>
In-Reply-To: <464073@nixpkgs.nixlore.dev>
References: <464073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464073/commits/c1a536f34d1a0924cef3a6da476178bb018034ea
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/nixos-rebuild/_nixos-rebuild   | 2 +-
 pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.8  | 2 +-
 pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh | 2 +-
 3 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/os-specific/linux/nixos-rebuild/_nixos-rebuild b/pkgs/os-specific/linux/nixos-rebuild/_nixos-rebuild
index 5517c274beb7..bc026ef75ac9 100644
--- a/pkgs/os-specific/linux/nixos-rebuild/_nixos-rebuild
+++ b/pkgs/os-specific/linux/nixos-rebuild/_nixos-rebuild
@@ -51,7 +51,7 @@ _nixos-rebuild() {
 
     # flakes options
     --commit-lock-file
-    --flake # flake-uri
+    --flake -F # flake-uri
     --override-input # input-name flake-uri
     --recreate-lock-file
     --update-input
diff --git a/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.8 b/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.8
index 2932a82e84f1..72ced00b81ef 100644
--- a/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.8
+++ b/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.8
@@ -21,7 +21,7 @@
 .br
 .Op Fl -file | f Ar path
 .Op Fl -attr | A Ar attrPath
-.Op Fl -flake Ar flake-uri
+.Op Fl -flake | F Ar flake-uri
 .Op Fl -no-flake
 .Op Fl -recreate-lock-file
 .Op Fl -no-update-lock-file
diff --git a/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh b/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh
index 7b1e99a2f819..65b3de6f72a2 100755
--- a/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh
+++ b/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh
@@ -176,7 +176,7 @@ while [ "$#" -gt 0 ]; do
       --no-ssh-tty)
         noSSHTTY=1
         ;;
-      --flake)
+      --flake|-F)
         flake="$1"
         shift 1
         ;;
