From: =?utf-8?q?=C2=B7=F0=90=91=91=F0=90=91=B4=F0=90=91=95=F0=90=91=91?= =?utf-8?q?=F0=90=91=A9=F0=90=91=A4?= <toastal@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] vimPlugins.cosh: init at 0.4.1
Date: Thu, 15 Oct 2026 06:16:06 +0000
Message-ID: <574272.patch.e43c946956c4@nixpkgs.nixlore.dev>
In-Reply-To: <574272@nixpkgs.nixlore.dev>
References: <574272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574272/commits/e43c946956c4d8b0e76eeef0accaa727bb6755ba
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Austin Horstman <khaneliman12@gmail.com>
---
 .../plugins/non-generated/cosh/default.nix    | 30 +++++++++++++++++++
 1 file changed, 30 insertions(+)
 create mode 100644 pkgs/applications/editors/vim/plugins/non-generated/cosh/default.nix

diff --git a/pkgs/applications/editors/vim/plugins/non-generated/cosh/default.nix b/pkgs/applications/editors/vim/plugins/non-generated/cosh/default.nix
new file mode 100644
index 000000000000..ab3a5b3cdc6e
--- /dev/null
+++ b/pkgs/applications/editors/vim/plugins/non-generated/cosh/default.nix
@@ -0,0 +1,30 @@
+{
+  lib,
+  vimUtils,
+  cosh,
+  ftdetect ? true,
+}:
+
+vimUtils.buildVimPlugin {
+  pname = "cosh";
+  inherit (cosh) version;
+  src = "${cosh.src}/vim";
+  # Upstream *only* ships syntax/cosh.vim, so providing a minimal ftdetect.
+  # Chill is the default detection for *.ch which causes a conflict. If
+  # installing the Vim plugin, force cosh by default. Opt out of detection with
+  # `let g:cosh_detect_ch = 0` in one’s vimrc or, alternatively,
+  # vimPlugins.cosh.override { ftdetect = false; } to entirely disable the file.
+  preInstall = lib.optionalString ftdetect /* bash */ ''
+    mkdir -p ftdetect
+    cat <<EOF >"ftdetect/cosh.vim"
+    ${/* vim */ ''
+      if get(g:, 'cosh_detect_ch', 1)
+        au BufNewFile,BufRead *.ch set filetype=cosh
+      endif
+    ''}EOF
+  '';
+  meta = {
+    inherit (cosh.meta) homepage license;
+    description = "Syntax highlighting & filetype detection for the cosh language";
+  };
+}
