From: "John Hamelink" <me@johnhame.link>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] emacsPackages.cognitive-complexity: init at 0-unstable-2026-04-14
Date: Sat, 15 Aug 2026 02:06:12 +0000
Message-ID: <552843.patch.9d24f5ab968c@nixpkgs.nixlore.dev>
In-Reply-To: <552843@nixpkgs.nixlore.dev>
References: <552843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552843/commits/9d24f5ab968cf3b4bb1ca95d01784bea29d7c201
X-GitHub-Login: johnhamelink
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
