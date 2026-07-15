From: "Luminar Leaf" <80571430+LuminarLeaf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] whisp: init at 1.6.1
Date: Wed, 15 Jul 2026 05:06:19 +0000
Message-ID: <542081.patch.72e309d088b4@nixpkgs.nixlore.dev>
In-Reply-To: <542081@nixpkgs.nixlore.dev>
References: <542081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542081/commits/72e309d088b45f436cb677da83237b3276089ec8
X-GitHub-Login: LuminarLeaf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Luminar Leaf <80571430+LuminarLeaf@users.noreply.github.com>
---
 pkgs/by-name/wh/whisp/package.nix | 81 +++++++++++++++++++++++++++++++
 1 file changed, 81 insertions(+)
 create mode 100644 pkgs/by-name/wh/whisp/package.nix

diff --git a/pkgs/by-name/wh/whisp/package.nix b/pkgs/by-name/wh/whisp/package.nix
new file mode 100644
index 000000000000..e9caf97dba9e
--- /dev/null
+++ b/pkgs/by-name/wh/whisp/package.nix
@@ -0,0 +1,81 @@
+{
+  lib,
+  fetchFromGitHub,
+  meson,
+  ninja,
+  wrapGAppsHook4,
+  gobject-introspection,
+  gettext,
+  python3Packages,
+  glib,
+  gtk4,
+  libadwaita,
+  tesseract,
+  withTesseractOCR ? true,
+}:
+python3Packages.buildPythonApplication (finalAttrs: {
+  pname = "whisp";
+  version = "1.6.1";
+
+  pyproject = false;
+
+  src = fetchFromGitHub {
+    owner = "tanaybhomia";
+    repo = "whisp";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-z9RAS+KlvCrDIQhbjmHSKDI0LRmkuMMsky3w3Jdozrs=";
+  };
+
+  nativeBuildInputs = [
+    meson
+    ninja
+    wrapGAppsHook4
+    gobject-introspection
+    gettext
+  ];
+
+  buildInputs = [
+    glib
+    gtk4
+    libadwaita
+  ];
+
+  dependencies =
+    with python3Packages;
+    (
+      [ pygobject3 ]
+      ++ lib.optionals withTesseractOCR [
+        pytesseract
+        pillow
+      ]
+    )
+    ++ lib.optional withTesseractOCR tesseract;
+
+  dontWrapGApps = true;
+
+  preFixup = ''
+    makeWrapperArgs+=(
+    "''${gappsWrapperArgs[@]}"
+    ${lib.optionalString withTesseractOCR ''--prefix PATH : "${lib.makeBinPath [ tesseract ]}"''}
+    )
+  '';
+
+  __structuredAttrs = true;
+
+  meta = {
+    description = "Scratchpad inspired by the 'anti-note' philosophy";
+    longDescription = ''
+      The Anti-Note for GNOME.
+      A fluid, gesture-driven scratchpad designed for absolute speed.
+    '';
+    homepage = "https://tanaybhomia.github.io/Whisp/";
+    changelog = "https://github.com/tanaybhomia/Whisp/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.gpl3Only;
+    mainProgram = "whisp";
+    maintainers = [
+      lib.maintainers.luminarleaf
+      lib.maintainers.theCapypara
+    ];
+    platforms = lib.platforms.linux;
+  };
+})
