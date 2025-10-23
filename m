From: "Sunny" <sunnybhowmick0310@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] emacsPackages.typst-preview: init at 0-unstable-2025-10-13
Date: Thu, 23 Oct 2025 07:50:04 +0000
Message-ID: <454810.patch.838c318d3e60@nixpkgs.nixlore.dev>
In-Reply-To: <454810@nixpkgs.nixlore.dev>
References: <454810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454810/commits/838c318d3e60ea7297e04bc35e5c67933ddf201c
X-GitHub-Login: sunworms
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual-packages/typst-preview/package.nix | 29 +++++++++++++++++++
 1 file changed, 29 insertions(+)
 create mode 100644 pkgs/applications/editors/emacs/elisp-packages/manual-packages/typst-preview/package.nix

diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/typst-preview/package.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/typst-preview/package.nix
new file mode 100644
index 000000000000..17d082ea7296
--- /dev/null
+++ b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/typst-preview/package.nix
@@ -0,0 +1,29 @@
+{
+  lib,
+  melpaBuild,
+  websocket,
+  f,
+  fetchFromGitHub,
+}:
+melpaBuild {
+  pname = "typst-preview";
+  version = "0-unstable-2025-10-13";
+  src = fetchFromGitHub {
+    owner = "havarddj";
+    repo = "typst-preview.el";
+    rev = "74244aef2545d7bb79b5396dc6503e23e6d239a7";
+    hash = "sha256-Bt2YvUpHx5vR+NwUVfk21h0BrLbuW182E0qqx1DNIOo=";
+  };
+
+  packageRequires = [
+    websocket
+    f
+  ];
+
+  meta = {
+    description = "Typst live preview minor mode for Emacs";
+    homepage = "https://github.com/havarddj/typst-preview.el";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ sunworms ];
+  };
+}
