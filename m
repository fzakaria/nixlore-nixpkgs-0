From: =?utf-8?q?=C2=B7=F0=90=91=91=F0=90=91=B4=F0=90=91=95=F0=90=91=91?= =?utf-8?q?=F0=90=91=A9=F0=90=91=A4?= <toastal@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] vimPlugins.cosh: patch up unescaped pipes
Date: Thu, 15 Oct 2026 06:16:07 +0000
Message-ID: <574272.patch.d1e146797612@nixpkgs.nixlore.dev>
In-Reply-To: <574272@nixpkgs.nixlore.dev>
References: <574272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574272/commits/d1e146797612897413584dccabd86be95125e452
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Email sent with patch. There are other Vim issues, but they don’t cause
a crash.
---
 .../vim/plugins/non-generated/cosh/default.nix      |  4 ++++
 .../non-generated/cosh/vim-escape-pipes.diff        | 13 +++++++++++++
 2 files changed, 17 insertions(+)
 create mode 100644 pkgs/applications/editors/vim/plugins/non-generated/cosh/vim-escape-pipes.diff

diff --git a/pkgs/applications/editors/vim/plugins/non-generated/cosh/default.nix b/pkgs/applications/editors/vim/plugins/non-generated/cosh/default.nix
index ab3a5b3cdc6e..4d78f32b7a76 100644
--- a/pkgs/applications/editors/vim/plugins/non-generated/cosh/default.nix
+++ b/pkgs/applications/editors/vim/plugins/non-generated/cosh/default.nix
@@ -9,6 +9,10 @@ vimUtils.buildVimPlugin {
   pname = "cosh";
   inherit (cosh) version;
   src = "${cosh.src}/vim";
+  patches = [
+    # Unescaped pipes, `|`, crashes. Patch emailed.
+    ./vim-escape-pipes.diff
+  ];
   # Upstream *only* ships syntax/cosh.vim, so providing a minimal ftdetect.
   # Chill is the default detection for *.ch which causes a conflict. If
   # installing the Vim plugin, force cosh by default. Opt out of detection with
diff --git a/pkgs/applications/editors/vim/plugins/non-generated/cosh/vim-escape-pipes.diff b/pkgs/applications/editors/vim/plugins/non-generated/cosh/vim-escape-pipes.diff
new file mode 100644
index 000000000000..6b67d1702f6f
--- /dev/null
+++ b/pkgs/applications/editors/vim/plugins/non-generated/cosh/vim-escape-pipes.diff
@@ -0,0 +1,13 @@
+--- a/syntax/cosh.vim
++++ b/syntax/cosh.vim
+@@ -211,8 +211,8 @@
+ syn keyword coshOperators values;
+ syn keyword coshOperators write;
+ syn keyword coshOperators writeline;
+-syn keyword coshOperators |;
+-syn keyword coshOperators ||;
++syn keyword coshOperators \|;
++syn keyword coshOperators \|\|;
+ 
+ syn keyword coshOperators var;
+ syn keyword coshOperators var!;
