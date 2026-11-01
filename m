From: "Vadym-Valdis Yudaiev" <judaew@outlook.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] emacsPackages.custom-css: init at unstable-2024-01-03
Date: Sun, 01 Nov 2026 01:01:01 +0000
Message-ID: <581608.patch.6b622145112b@nixpkgs.nixlore.dev>
In-Reply-To: <581608@nixpkgs.nixlore.dev>
References: <581608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581608/commits/6b622145112b2beb92c094ac5f871eb23069a11d
X-GitHub-Login: judaew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual-packages/custom-css/package.nix    | 41 +++++++++++++++++++
 1 file changed, 41 insertions(+)
 create mode 100644 pkgs/applications/editors/emacs/elisp-packages/manual-packages/custom-css/package.nix

diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/custom-css/package.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/custom-css/package.nix
new file mode 100644
index 000000000000..c4635528ddf9
--- /dev/null
+++ b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/custom-css/package.nix
@@ -0,0 +1,41 @@
+{
+  lib,
+  fetchFromGitHub,
+  unstableGitUpdater,
+  melpaBuild,
+  emacs,
+  pkg-config,
+}:
+
+melpaBuild {
+  pname = "custom-css";
+  version = "0-unstable-2024-01-03";
+
+  src = fetchFromGitHub {
+    owner = "florommel";
+    repo = "custom-css";
+    rev = "dd980c8494bc4244eaff11bef3e2e62ca7aef5f2";
+    hash = "sha256-FiWdj++QK9Bov9gfe7KQH8wcD0xctaJzYb43/1XhFj0=";
+  };
+
+  nativeBuildInputs = [ pkg-config ];
+  buildInputs = lib.filter (x: x.pname == "gtk+3") emacs.buildInputs;
+
+  preBuild = ''
+    make
+  '';
+
+  files = ''
+    (:defaults "custom-css-module.so")
+  '';
+
+  passthru.updateScript = unstableGitUpdater { };
+
+  meta = {
+    description = "Style Emacs's GTK widgets with custom CSS";
+    homepage = "https://github.com/florommel/custom-css";
+    platforms = lib.platforms.linux;
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ judaew ];
+  };
+}
