From: "Momi-V" <83947761+Momi-V@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nix-bash-completions: Fix nix-store --gc completion for --print-roots
Date: Tue, 20 Oct 2026 19:34:48 +0000
Message-ID: <576520.patch.58e2393899bd@nixpkgs.nixlore.dev>
In-Reply-To: <576520@nixpkgs.nixlore.dev>
References: <576520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576520/commits/58e2393899bd5c02f6df312b409348a34e17b93a
X-GitHub-Login: Momi-V
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes the exclusion group for --print-roots in nix-store completion to use pipe separators instead of spaces, preventing bash word splitting issues.
---
 ...-nix-store-gc-print-roots-completion.patch | 45 +++++++++++++++++++
 .../ni/nix-bash-completions/package.nix       |  5 +++
 2 files changed, 50 insertions(+)
 create mode 100644 pkgs/by-name/ni/nix-bash-completions/0002-fix-nix-store-gc-print-roots-completion.patch

diff --git a/pkgs/by-name/ni/nix-bash-completions/0002-fix-nix-store-gc-print-roots-completion.patch b/pkgs/by-name/ni/nix-bash-completions/0002-fix-nix-store-gc-print-roots-completion.patch
new file mode 100644
index 000000000000..db4a19b35113
--- /dev/null
+++ b/pkgs/by-name/ni/nix-bash-completions/0002-fix-nix-store-gc-print-roots-completion.patch
@@ -0,0 +1,45 @@
+From 135798f6dff7cf5167906cecc0e9c86860c70f36 Mon Sep 17 00:00:00 2001
+From: Momi-V <git@volzsys.de>
+Date: Mon, 20 Jun 2026 00:00:00 +0200
+Subject: [PATCH] nix-store --gc: fix exclusion group for --print-roots
+
+The exclusion group for --print-roots used spaces instead of pipe
+separators: '(- --print* --delete)--print-roots'.
+
+Since the spec is expanded unquoted via ${nix_gc_common[*]}, the
+spaces trigger bash word splitting, breaking the single spec string
+into three separate positional arguments:
+
+  (-          --print*      --delete)--print-roots
+
+The _parse() function then creates a bogus options entry for each
+fragment, causing --delete)--print-roots and --print* to appear
+as completion candidates when running:
+
+  $ nix-store --gc --<TAB>
+
+Fix: replace the two spaces with pipe characters to match the other
+three entries in nix_gc_common:
+
+  '(-|--print*|--delete)--print-roots'
+
+https://github.com/NixOS/nix/issues/16069
+---
+ _nix | 2 +-
+ 1 file changed, 1 insertion(+), 1 deletion(-)
+
+diff --git a/_nix b/_nix
+index 6773028..efcf880 100644
+--- a/_nix
++++ b/_nix
+@@ -404,7 +404,7 @@ function _nix_completion () {
+     local nix_dry_run='--dry-run'
+ 
+     local -a nix_gc_common=(
+-        '(- --print* --delete)--print-roots'
++        '(-|--print*|--delete)--print-roots'
+             '(-|--print*|--delete)--print-live'
+             '(-|--print*|--delete)--print-dead'
+             '(-|--print*|--delete)--delete'
+-- 
+2.50.1
diff --git a/pkgs/by-name/ni/nix-bash-completions/package.nix b/pkgs/by-name/ni/nix-bash-completions/package.nix
index 689eb2a0e694..f902ec44182e 100644
--- a/pkgs/by-name/ni/nix-bash-completions/package.nix
+++ b/pkgs/by-name/ni/nix-bash-completions/package.nix
@@ -25,6 +25,11 @@ stdenv.mkDerivation (finalAttrs: {
     # Fix completion with Nix 2.4+ on non-NixOS: https://github.com/hedning/nix-bash-completions/pull/26
     # Rebased locally due to conflict with the above patch (https://github.com/hedning/nix-bash-completions/pull/28).
     ./0001-Fix-completion-with-Nix-2.4-on-non-NixOS.patch
+
+    # Fix nix-store --gc completion: --print-roots exclusion group used spaces
+    # instead of pipes, causing word splitting that produced bogus candidates
+    # like --delete)--print-roots. https://github.com/NixOS/nix/issues/16069
+    ./0002-fix-nix-store-gc-print-roots-completion.patch
   ];
 
   postPatch = ''
