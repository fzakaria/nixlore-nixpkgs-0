From: "zstg" <o0vckutt@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] emacsPackages.opencode: init at 0.0.1
Date: Thu, 15 Jan 2026 07:06:59 +0000
Message-ID: <480269.patch.9af937846874@nixpkgs.nixlore.dev>
In-Reply-To: <480269@nixpkgs.nixlore.dev>
References: <480269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480269/commits/9af93784687471f02b025f104bea3369b3d17800
X-GitHub-Login: zstg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual-packages/opencode/package.nix      | 38 +++++++++++++++++++
 1 file changed, 38 insertions(+)
 create mode 100644 pkgs/applications/editors/emacs/elisp-packages/manual-packages/opencode/package.nix

diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/opencode/package.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/opencode/package.nix
new file mode 100644
index 000000000000..40ed1952c9c4
--- /dev/null
+++ b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/opencode/package.nix
@@ -0,0 +1,38 @@
+{ lib
+, emacs
+, emacsPackages
+, fetchgit
+}:
+
+emacsPackages.melpaBuild (finalAttrs: {
+  pname = "opencode";
+  version = "0.1.0";
+
+  src = fetchgit {
+    url = "https://codeberg.org/sczi/opencode.el";
+    rev = "dad7f2c418018b991701255b79cfb3be842fdb0a";
+    sha256 = "sha256-+eJlOF4Fpm+dp5tqT6V7ktURF4BgEcKQkCkXChUiaPo=";
+  };
+
+
+  packageRequires = with emacsPackages; [
+    magit
+    markdown-mode
+    plz
+    plz-media-type
+    plz-event-source
+  ];
+
+  meta =  {
+    description = "Emacs integration for OpenCode AI tooling";
+    maintainers = with lib.maintainers; [ zstg ];
+    license = lib.licenses.gpl3;
+    platforms = [
+      "aarch64-darwin"
+      "aarch64-linux"
+      "x86_64-darwin"
+      "x86_64-linux"
+      "x86_64-windows"
+    ];
+  };
+})
