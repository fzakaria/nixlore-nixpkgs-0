From: "Farid Zakaria" <farid.m.zakaria@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] vimPlugins.b4-review-vim: init at 0.15.2
Date: Mon, 27 Jul 2026 07:03:30 +0000
Message-ID: <546201.patch.cb040dcbde12@nixpkgs.nixlore.dev>
In-Reply-To: <546201@nixpkgs.nixlore.dev>
References: <546201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546201/commits/cb040dcbde1218621aede0d27a89c322767bc045
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

b4's `misc/vim` directory provides ftdetect/ftplugin/syntax files that
highlight the `b4 review` reply editor (activating for *.b4-review.eml
buffers). Package them as a Vim/Neovim plugin, sourced from the b4
package's `passthru.src-misc` so the version stays in lockstep with b4
itself, following the notmuch-vim/hurl precedent.

Assisted-by: Claude Code (Claude Opus 4.8)
(cherry picked from commit 9dca5046aada0f19ced82a04308211f74b242d96)
---
 .../non-generated/b4-review-vim/default.nix   | 19 +++++++++++++++++++
 1 file changed, 19 insertions(+)
 create mode 100644 pkgs/applications/editors/vim/plugins/non-generated/b4-review-vim/default.nix

diff --git a/pkgs/applications/editors/vim/plugins/non-generated/b4-review-vim/default.nix b/pkgs/applications/editors/vim/plugins/non-generated/b4-review-vim/default.nix
new file mode 100644
index 000000000000..f9de458f3f9b
--- /dev/null
+++ b/pkgs/applications/editors/vim/plugins/non-generated/b4-review-vim/default.nix
@@ -0,0 +1,19 @@
+{
+  lib,
+  vimUtils,
+  b4,
+}:
+vimUtils.buildVimPlugin {
+  pname = "b4-review-vim";
+  inherit (b4) version;
+
+  src = b4.src-misc;
+  sourceRoot = "${b4.src-misc.name}/misc/vim";
+
+  meta = {
+    description = "Vim syntax highlighting for the b4 review reply editor";
+    homepage = "https://git.kernel.org/pub/scm/utils/b4/b4.git/about";
+    license = lib.licenses.gpl2Only;
+    maintainers = with lib.maintainers; [ fzakaria ];
+  };
+}
