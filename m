From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] censor: init at 0.3.0
Date: Fri, 19 Dec 2025 09:51:46 +0000
Message-ID: <472335.patch.87a93ea2d254@nixpkgs.nixlore.dev>
In-Reply-To: <472335@nixpkgs.nixlore.dev>
References: <472335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472335/commits/87a93ea2d254161c2f7b5079cb6dd6a51a8ea14b
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ce/censor/package.nix | 58 ++++++++++++++++++++++++++++++
 1 file changed, 58 insertions(+)
 create mode 100644 pkgs/by-name/ce/censor/package.nix

diff --git a/pkgs/by-name/ce/censor/package.nix b/pkgs/by-name/ce/censor/package.nix
new file mode 100644
index 000000000000..6aa4cebf3ac0
--- /dev/null
+++ b/pkgs/by-name/ce/censor/package.nix
@@ -0,0 +1,58 @@
+{
+  lib,
+  fetchFromGitea,
+  python3Packages,
+  wrapGAppsHook4,
+  gobject-introspection,
+  libadwaita,
+  meson,
+  ninja,
+  pkg-config,
+  desktop-file-utils,
+}:
+
+python3Packages.buildPythonApplication rec {
+  pname = "censor";
+  version = "0.3.0";
+  pyproject = false;
+
+  src = fetchFromGitea {
+    domain = "codeberg.org";
+    owner = "censor";
+    repo = "Censor";
+    tag = "v${version}";
+    hash = "sha256-16Cy9yNOLvdVZ234kTB8fa585eI4f7yVnbMoPcHtGHk=";
+  };
+
+  nativeBuildInputs = [
+    meson
+    ninja
+    pkg-config
+    gobject-introspection
+    wrapGAppsHook4
+    desktop-file-utils
+  ];
+
+  buildInputs = [
+    libadwaita
+  ];
+
+  dependencies = with python3Packages; [
+    pygobject3
+    pymupdf
+  ];
+
+  dontWrapGApps = true;
+
+  preFixup = ''
+    makeWrapperArgs+=("''${gappsWrapperArgs[@]}")
+  '';
+
+  meta = {
+    description = "PDF document redaction for the GNOME desktop";
+    homepage = "https://codeberg.org/censor/Censor";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ onny ];
+    mainProgram = "censor";
+  };
+}
