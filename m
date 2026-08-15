From: "John Hamelink" <me@johnhame.link>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] emacsPackages.nix3: init at 0-unstable-2025-03-15
Date: Sat, 15 Aug 2026 13:00:43 +0000
Message-ID: <552973.patch.971179556820@nixpkgs.nixlore.dev>
In-Reply-To: <552973@nixpkgs.nixlore.dev>
References: <552973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552973/commits/97117955682008247a239f0369c3b61c1dc18aaf
X-GitHub-Login: johnhamelink
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update the license to LGPL2.1 Only

Use unstableGitUpdater

Update pkgs/applications/editors/emacs/elisp-packages/manual-packages/nix3/package.nix

Co-authored-by: LIN, Jian <me@linj.tech>

Define license as GPL2.1-plus
---
 .../manual-packages/nix3/package.nix          | 36 +++++++++++++++++++
 1 file changed, 36 insertions(+)
 create mode 100644 pkgs/applications/editors/emacs/elisp-packages/manual-packages/nix3/package.nix

diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/nix3/package.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/nix3/package.nix
new file mode 100644
index 000000000000..d04464e82182
--- /dev/null
+++ b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/nix3/package.nix
@@ -0,0 +1,36 @@
+{
+  lib,
+  unstableGitUpdater,
+  melpaBuild,
+  fetchFromGitHub,
+  promise,
+  magit-section,
+  s,
+}:
+melpaBuild {
+  pname = "nix3";
+  version = "0-unstable-2025-03-15";
+  src = fetchFromGitHub {
+    owner = "emacs-twist";
+    repo = "nix3.el";
+    rev = "6e8a7c3b2683a0fdae2a968e211c3585580fbca5";
+    hash = "sha256-2rg5S/ElHfXFgomnkjkoPjd37jH6c52TsBhNCFvIE+4=";
+  };
+
+  files = ''(:defaults "extra/*.el")'';
+
+  packageRequires = [
+    promise
+    magit-section
+    s
+  ];
+
+  passthru.updateScript = unstableGitUpdater { };
+
+  meta = {
+    homepage = "https://github.com/emacs-twist/nix3.el";
+    description = "Emacs interface to experimental commands of Nix";
+    license = lib.licenses.lgpl21Plus;
+    maintainers = with lib.maintainers; [ johnhamelink ];
+  };
+}
