From: =?utf-8?q?=C2=B7=F0=90=91=91=F0=90=91=B4=F0=90=91=95=F0=90=91=91?= =?utf-8?q?=F0=90=91=A9=F0=90=91=A4?= <toastal@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] vimPlugins.cosh: remove pipe bug patch
Date: Tue, 17 Nov 2026 18:30:50 +0000
Message-ID: <589605.patch.bfd0031d5097@nixpkgs.nixlore.dev>
In-Reply-To: <589605@nixpkgs.nixlore.dev>
References: <589605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589605/commits/bfd0031d5097119736df5742b4338c2ad72be6fb
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../vim/plugins/non-generated/cosh/default.nix      |  4 ----
 .../non-generated/cosh/vim-escape-pipes.diff        | 13 -------------
 2 files changed, 17 deletions(-)
 delete mode 100644 pkgs/applications/editors/vim/plugins/non-generated/cosh/vim-escape-pipes.diff

diff --git a/pkgs/applications/editors/vim/plugins/non-generated/cosh/default.nix b/pkgs/applications/editors/vim/plugins/non-generated/cosh/default.nix
index 4d78f32b7a76..ab3a5b3cdc6e 100644
--- a/pkgs/applications/editors/vim/plugins/non-generated/cosh/default.nix
+++ b/pkgs/applications/editors/vim/plugins/non-generated/cosh/default.nix
@@ -9,10 +9,6 @@ vimUtils.buildVimPlugin {
   pname = "cosh";
   inherit (cosh) version;
   src = "${cosh.src}/vim";
-  patches = [
-    # Unescaped pipes, `|`, crashes. Patch emailed.
-    ./vim-escape-pipes.diff
-  ];
   # Upstream *only* ships syntax/cosh.vim, so providing a minimal ftdetect.
   # Chill is the default detection for *.ch which causes a conflict. If
   # installing the Vim plugin, force cosh by default. Opt out of detection with
diff --git a/pkgs/applications/editors/vim/plugins/non-generated/cosh/vim-escape-pipes.diff b/pkgs/applications/editors/vim/plugins/non-generated/cosh/vim-escape-pipes.diff
deleted file mode 100644
index 6b67d1702f6f..000000000000
--- a/pkgs/applications/editors/vim/plugins/non-generated/cosh/vim-escape-pipes.diff
+++ /dev/null
@@ -1,13 +0,0 @@
---- a/syntax/cosh.vim
-+++ b/syntax/cosh.vim
-@@ -211,8 +211,8 @@
- syn keyword coshOperators values;
- syn keyword coshOperators write;
- syn keyword coshOperators writeline;
--syn keyword coshOperators |;
--syn keyword coshOperators ||;
-+syn keyword coshOperators \|;
-+syn keyword coshOperators \|\|;
- 
- syn keyword coshOperators var;
- syn keyword coshOperators var!;
