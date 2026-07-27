From: "Farid Zakaria" <farid.m.zakaria@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] emacsPackages.b4-review-mode: init at 0.15.2
Date: Mon, 27 Jul 2026 07:03:31 +0000
Message-ID: <546201.patch.d20b2b7f7347@nixpkgs.nixlore.dev>
In-Reply-To: <546201@nixpkgs.nixlore.dev>
References: <546201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546201/commits/d20b2b7f7347ec9c9ac9a59b17bb0b06dd9df554
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

b4's `misc/emacs/b4-review-mode.el` provides a major mode that
highlights the `b4 review` reply editor (autoloading for *.b4-review.eml
files). Package it via melpaBuild, sourced from the b4 package's
`passthru.src-misc` so the version stays in lockstep with b4 itself,
mirroring the b4-review-vim plugin.

Assisted-by: Claude Code (Claude Opus 4.8)
(cherry picked from commit e7c911fdffb404c1f3ce0c4045f7f35346e33aaa)
---
 .../b4-review-mode/package.nix                | 19 +++++++++++++++++++
 1 file changed, 19 insertions(+)
 create mode 100644 pkgs/applications/editors/emacs/elisp-packages/manual-packages/b4-review-mode/package.nix

diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/b4-review-mode/package.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/b4-review-mode/package.nix
new file mode 100644
index 000000000000..ac762925fe75
--- /dev/null
+++ b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/b4-review-mode/package.nix
@@ -0,0 +1,19 @@
+{
+  lib,
+  b4,
+  melpaBuild,
+}:
+melpaBuild {
+  pname = "b4-review-mode";
+  inherit (b4) version;
+
+  src = b4.src-misc;
+  sourceRoot = "${b4.src-misc.name}/misc/emacs";
+
+  meta = {
+    description = "Emacs major mode with highlighting for the b4 review reply editor";
+    homepage = "https://git.kernel.org/pub/scm/utils/b4/b4.git/about";
+    license = lib.licenses.gpl2Only;
+    maintainers = with lib.maintainers; [ fzakaria ];
+  };
+}
