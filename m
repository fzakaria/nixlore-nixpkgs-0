From: "Anton Tetov Johansson" <anton@tetov.se>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] emacsPackages.org-publish-rss: init at 0-unstable-2026-01-09
Date: Thu, 05 Mar 2026 11:24:02 +0000
Message-ID: <496860.patch.b1d35b36263f@nixpkgs.nixlore.dev>
In-Reply-To: <496860@nixpkgs.nixlore.dev>
References: <496860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496860/commits/b1d35b36263f6a7736aad47f107d6f4d8578dce5
X-GitHub-Login: tetov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../org-publish-rss/package.nix               | 28 +++++++++++++++++++
 1 file changed, 28 insertions(+)
 create mode 100644 pkgs/applications/editors/emacs/elisp-packages/manual-packages/org-publish-rss/package.nix

diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/org-publish-rss/package.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/org-publish-rss/package.nix
new file mode 100644
index 000000000000..55c222e9e739
--- /dev/null
+++ b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/org-publish-rss/package.nix
@@ -0,0 +1,28 @@
+{
+  lib,
+  melpaBuild,
+  fetchFromSourcehut,
+  unstableGitUpdater,
+}:
+
+melpaBuild {
+  pname = "org-publish-rss";
+  version = "0-unstable-2026-01-09";
+
+  src = fetchFromSourcehut {
+    vc = "git";
+    owner = "~taingram";
+    repo = "org-publish-rss";
+    rev = "92aa98cb41635f7dd577295223a64ae44b80c99d";
+    hash = "sha256-OPAyTLcYSKYqCcO6DP0yfoNYsIZzOwhZ0u9YcE4+TFU=";
+  };
+
+  passthru.updateScript = unstableGitUpdater { };
+
+  meta = {
+    description = "Automatically generate RSS feeds for org-publish projects";
+    homepage = "https://git.sr.ht/~taingram/org-publish-rss";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ tetov ];
+  };
+}
