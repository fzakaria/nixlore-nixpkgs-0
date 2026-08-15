From: "John Hamelink" <me@johnhame.link>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] emacsPackages.info-variable-pitch: init at 0-unstable-2022-06-18
Date: Sat, 15 Aug 2026 02:40:07 +0000
Message-ID: <552854.patch.eb2f17318c9a@nixpkgs.nixlore.dev>
In-Reply-To: <552854@nixpkgs.nixlore.dev>
References: <552854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552854/commits/eb2f17318c9a7deeba43ee6a3a97a4bab5880339
X-GitHub-Login: johnhamelink
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fix homepage URL

Use unstableGitUpdater
---
 .../info-variable-pitch/package.nix           | 28 +++++++++++++++++++
 1 file changed, 28 insertions(+)
 create mode 100644 pkgs/applications/editors/emacs/elisp-packages/manual-packages/info-variable-pitch/package.nix

diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/info-variable-pitch/package.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/info-variable-pitch/package.nix
new file mode 100644
index 000000000000..1c7fa78abde3
--- /dev/null
+++ b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/info-variable-pitch/package.nix
@@ -0,0 +1,28 @@
+{
+  lib,
+  melpaBuild,
+  fetchFromGitHub,
+  s,
+  unstableGitUpdater,
+}:
+melpaBuild {
+  pname = "info-variable-pitch";
+  version = "0-unstable-2022-06-18";
+  src = fetchFromGitHub {
+    owner = "kisaragi-hiu";
+    repo = "info-variable-pitch";
+    rev = "e18e8dfb5dbea304fcf2312eb6cc8a0736e6eda0";
+    hash = "sha256-/xp28m7RLRSXIveeTJnSElfu0XIXDmVvE3uJb8fpRJo=";
+  };
+
+  packageRequires = [ s ];
+
+  passthru.updateScript = unstableGitUpdater { };
+
+  meta = {
+    homepage = "https://github.com/kisaragi-hiu/info-variable-pitch";
+    description = "Like org-variable-pitch but for Info";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ johnhamelink ];
+  };
+}
