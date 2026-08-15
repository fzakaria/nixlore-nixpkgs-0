From: "John Hamelink" <me@johnhame.link>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] emacsPackages.eglot-x: init at 0.6
Date: Sat, 15 Aug 2026 02:30:09 +0000
Message-ID: <552848.patch.aa4a6a502490@nixpkgs.nixlore.dev>
In-Reply-To: <552848@nixpkgs.nixlore.dev>
References: <552848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552848/commits/aa4a6a5024908a7eb8c216568d8712fce70d13cd
X-GitHub-Login: johnhamelink
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Use unstableGitUpdater, use 0-based version number
---
 .../manual-packages/eglot-x/package.nix       | 25 +++++++++++++++++++
 1 file changed, 25 insertions(+)
 create mode 100644 pkgs/applications/editors/emacs/elisp-packages/manual-packages/eglot-x/package.nix

diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/eglot-x/package.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/eglot-x/package.nix
new file mode 100644
index 000000000000..645aeb6e8c98
--- /dev/null
+++ b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/eglot-x/package.nix
@@ -0,0 +1,25 @@
+{
+  lib,
+  melpaBuild,
+  fetchFromGitHub,
+  unstableGitUpdater,
+}:
+melpaBuild {
+  pname = "eglot-x";
+  version = "0-unstable-2026-02-16";
+  src = fetchFromGitHub {
+    owner = "nemethf";
+    repo = "eglot-x";
+    rev = "46bca93291727454dd92567e761a1e2ab5622590";
+    hash = "sha256-c8NzzK7SOYYDB803Osp3TOymrmwC07+dcvbI4waAfco=";
+  };
+
+  passthru.updateScript = unstableGitUpdater { };
+
+  meta = {
+    homepage = "https://github.com/nemethf/eglot-x";
+    description = "Protocol extensions for Eglot";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ johnhamelink ];
+  };
+}
