From: "John Hamelink" <me@johnhame.link>
To: nixpkgs@nixlore.dev
Subject: [PATCH 051/100] emacsPackages.cognitive-complexity: init at 0-unstable-2026-04-14
Date: Wed, 02 Sep 2026 23:15:09 +0000
Message-ID: <559318.patch.3bcc942cfb66@nixpkgs.nixlore.dev>
In-Reply-To: <559318@nixpkgs.nixlore.dev>
References: <559318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559318/commits/3bcc942cfb66810c67920289be2debf9910c59c8
X-GitHub-Login: raducu427
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Use unstableGitUpdater
---
 .../cognitive-complexity/package.nix          | 25 +++++++++++++++++++
 1 file changed, 25 insertions(+)
 create mode 100644 pkgs/applications/editors/emacs/elisp-packages/manual-packages/cognitive-complexity/package.nix

diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/cognitive-complexity/package.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/cognitive-complexity/package.nix
new file mode 100644
index 000000000000..53a277a6a29e
--- /dev/null
+++ b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/cognitive-complexity/package.nix
@@ -0,0 +1,25 @@
+{
+  lib,
+  unstableGitUpdater,
+  melpaBuild,
+  fetchFromGitHub,
+}:
+melpaBuild {
+  pname = "cognitive-complexity";
+  version = "0-unstable-2026-04-14";
+  src = fetchFromGitHub {
+    owner = "emacs-vs";
+    repo = "cognitive-complexity";
+    rev = "b45afe9bf65943f985b645cea514212dc734349b";
+    hash = "sha256-wPS/2yIQjqFWqlyf1qpd+FrvVH5KBL+kpSCW3bgmDL8=";
+  };
+
+  passthru.updateScript = unstableGitUpdater { };
+
+  meta = {
+    homepage = "https://github.com/emacs-vs/cognitive-complexity";
+    description = "Show cognitive complexity of code";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ johnhamelink ];
+  };
+}
