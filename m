From: "euxane" <euxane.trangirard@euxane.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] scantpaper: init at 3.0.6
Date: Tue, 12 May 2026 18:57:20 +0000
Message-ID: <519513.patch.d435fcea6a34@nixpkgs.nixlore.dev>
In-Reply-To: <519513@nixpkgs.nixlore.dev>
References: <519513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519513/commits/d435fcea6a34beb76915df6276ee8c8a526f8b6d
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit b59d920e2bec7128c0a3daa673f47b174b7ab91e)
---
 pkgs/by-name/sc/scantpaper/package.nix | 115 +++++++++++++++++++++++++
 1 file changed, 115 insertions(+)
 create mode 100644 pkgs/by-name/sc/scantpaper/package.nix

diff --git a/pkgs/by-name/sc/scantpaper/package.nix b/pkgs/by-name/sc/scantpaper/package.nix
new file mode 100644
index 000000000000..97b06796cba5
--- /dev/null
+++ b/pkgs/by-name/sc/scantpaper/package.nix
@@ -0,0 +1,115 @@
+{
+  lib,
+  python3,
+  fetchFromGitHub,
+  wrapGAppsHook3,
+
+  # libs
+  gobject-introspection,
+  goocanvas_2,
+  unpaper,
+  djvulibre,
+  libtiff,
+  qpdf,
+
+  # tests
+  writableTmpDirAsHomeHook,
+  xvfb,
+  imagemagickBig,
+  poppler-utils,
+  ghostscript,
+  tesseract,
+}:
+
+let
+  runtimeExecDeps = [
+    unpaper
+    tesseract
+    djvulibre
+    libtiff
+    qpdf
+  ];
+
+in
+python3.pkgs.buildPythonApplication rec {
+  pname = "scantpaper";
+  version = "3.0.6";
+
+  src = fetchFromGitHub {
+    owner = "carygravel";
+    repo = "scantpaper";
+    rev = "v${version}";
+    hash = "sha256-MKO5/MIlgjWrL+xUVBe84PgUXUGR0tTxUrJed8LegZc=";
+  };
+
+  pyproject = true;
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  dontWrapGApps = true;
+  preFixup = ''
+    makeWrapperArgs+=("''${gappsWrapperArgs[@]}")
+  '';
+
+  postPatch = ''
+    # disable formatting check, which breaks on Black version change
+    substituteInPlace pyproject.toml \
+      --replace "--black" ""
+  '';
+
+  build-system = with python3.pkgs; [
+    setuptools
+  ];
+
+  dependencies =
+    (with python3.pkgs; [
+      img2pdf
+      ocrmypdf
+      pycairo
+      pygobject3
+      sane
+      tesserocr
+      python-iso639
+    ])
+    ++ [
+      goocanvas_2
+    ];
+
+  nativeBuildInputs = [
+    wrapGAppsHook3
+    gobject-introspection
+    writableTmpDirAsHomeHook
+  ];
+
+  nativeCheckInputs =
+    (with python3.pkgs; [
+      pytestCheckHook
+      pytest-cov # segfault with pytest-cov-stub
+      pytest-mock
+      pytest-xvfb
+      pytest-timeout
+    ])
+    ++ [
+      xvfb
+      imagemagickBig # "big" version needed for text rendering in tests
+      poppler-utils
+      ghostscript
+    ]
+    ++ runtimeExecDeps;
+
+  makeWrapperArgs = [
+    "--prefix"
+    "PATH"
+    ":"
+    (lib.makeBinPath runtimeExecDeps)
+  ];
+
+  meta = with lib; {
+    description = "GUI to produce PDFs or DjVus from scanned documents";
+    homepage = "https://github.com/carygravel/scantpaper";
+    license = licenses.gpl3Only;
+    maintainers = with maintainers; [ euxane ];
+    platforms = platforms.linux;
+    mainProgram = "scantpaper";
+  };
+}
