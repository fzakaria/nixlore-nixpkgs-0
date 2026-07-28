From: "Shun Ueda" <git@shunueda.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] emacsPackages.kitty-graphics: init at 1.0.0
Date: Tue, 28 Jul 2026 15:06:19 +0000
Message-ID: <546716.patch.e41b1bc5eeec@nixpkgs.nixlore.dev>
In-Reply-To: <546716@nixpkgs.nixlore.dev>
References: <546716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546716/commits/e41b1bc5eeec09e205f98d94832934b09426eeec
X-GitHub-Login: shunueda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../kitty-graphics/package.nix                | 27 +++++++++++++++++++
 1 file changed, 27 insertions(+)
 create mode 100644 pkgs/applications/editors/emacs/elisp-packages/manual-packages/kitty-graphics/package.nix

diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/kitty-graphics/package.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/kitty-graphics/package.nix
new file mode 100644
index 000000000000..f3c0ffb4aa46
--- /dev/null
+++ b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/kitty-graphics/package.nix
@@ -0,0 +1,27 @@
+{
+  lib,
+  melpaBuild,
+  fetchFromGitHub,
+  nix-update-script,
+}:
+
+melpaBuild {
+  pname = "kitty-graphics";
+  version = "1.0.0";
+
+  src = fetchFromGitHub {
+    owner = "cashmeredev";
+    repo = "kitty-graphics.el";
+    rev = "v1.0.0";
+    hash = "sha256-wctqnbM7vdQndXl6uArLdfMHYdU6tdN7MWp2Rxdz668=";
+  };
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Display images in terminal Emacs (emacs -nw) via the Kitty graphics protocol or Sixel";
+    homepage = "https://github.com/cashmeredev/kitty-graphics.el";
+    license = lib.licenses.gpl2Plus;
+    maintainers = [ lib.maintainers.shunueda ];
+  };
+}
