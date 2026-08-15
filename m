From: "John Hamelink" <me@johnhame.link>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] emacsPackages.wile: init at 0-unstable-2025-03-27
Date: Sat, 15 Aug 2026 13:09:15 +0000
Message-ID: <552974.patch.adad13ae7214@nixpkgs.nixlore.dev>
In-Reply-To: <552974@nixpkgs.nixlore.dev>
References: <552974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552974/commits/adad13ae72148e588b96daffdbe9950e9f6b2b79
X-GitHub-Login: johnhamelink
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Use unstableGitUpdater
---
 .../manual-packages/wile/package.nix          | 27 +++++++++++++++++++
 1 file changed, 27 insertions(+)
 create mode 100644 pkgs/applications/editors/emacs/elisp-packages/manual-packages/wile/package.nix

diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/wile/package.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/wile/package.nix
new file mode 100644
index 000000000000..c08d8a3196d4
--- /dev/null
+++ b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/wile/package.nix
@@ -0,0 +1,27 @@
+{
+  lib,
+  unstableGitUpdater,
+  melpaBuild,
+  fetchFromGitea,
+}:
+melpaBuild {
+  pname = "wile";
+  version = "0-unstable-2025-03-27";
+  src = fetchFromGitea {
+    domain = "codeberg.org";
+    owner = "rahguzar";
+    repo = "wile";
+    rev = "d24f78ac8dac6b90acf7fcacdf8a09b849ba353c";
+    hash = "sha256-dLyOvijabSMFuOJiWGbMhAZiKXpppUWi5nKS7Q9ry+I=";
+  };
+
+  passthru.updateScript = unstableGitUpdater { };
+
+  meta = {
+    homepage = "https://codeberg.org/rahguzar/wile";
+    description = "Control iwd managed wifi devices from Emacs";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ johnhamelink ];
+  };
+
+}
