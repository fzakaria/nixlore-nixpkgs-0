From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] sideband: init at 1.9.6
Date: Tue, 02 Jun 2026 09:30:34 +0000
Message-ID: <527067.patch.387977398ea8@nixpkgs.nixlore.dev>
In-Reply-To: <527067@nixpkgs.nixlore.dev>
References: <527067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527067/commits/387977398ea8e0558d57d8adab1816bdeb9ecca8
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Gaétan Lepage <gaetan@glepage.com>
Co-authored-by: Benjamin Saunders <ben.e.saunders@gmail.com>
---
 pkgs/by-name/si/sideband/package.nix | 86 ++++++++++++++++++++++++++++
 1 file changed, 86 insertions(+)
 create mode 100644 pkgs/by-name/si/sideband/package.nix

diff --git a/pkgs/by-name/si/sideband/package.nix b/pkgs/by-name/si/sideband/package.nix
new file mode 100644
index 000000000000..1311e2e4ca9b
--- /dev/null
+++ b/pkgs/by-name/si/sideband/package.nix
@@ -0,0 +1,86 @@
+{
+  lib,
+  python3Packages,
+  fetchFromGitHub,
+  versionCheckHook,
+}:
+
+python3Packages.buildPythonApplication (finalAttrs: {
+  pname = "sideband";
+  version = "1.9.6";
+  pyproject = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "markqvist";
+    repo = "Sideband";
+    tag = finalAttrs.version;
+    hash = "sha256-Dbhi4Sz+a42OILXcSfNNM4UDqMV5gHJ5xfYUMEON3ws=";
+  };
+
+  # Unable to upstream all of this
+  # Reason: An owner of this repository has disabled the ability to open pull requests.
+  postPatch = ''
+    substituteInPlace setup.py \
+      --replace-fail \
+        "lxst>=0.4.6" \
+        "lxst" \
+      --replace-fail \
+        '"kivymd")' \
+        '"sbapp/kivymd")'
+
+    substituteInPlace sbapp/main.py \
+      --replace-fail \
+        "1.9.2" \
+        "1.9.6"
+  '';
+
+  build-system = with python3Packages; [
+    setuptools
+  ];
+
+  dependencies =
+    with python3Packages;
+    [
+      audioop-lts
+      beautifulsoup4
+      ffpyplayer
+      kivy
+      lxmf
+      lxst
+      materialyoucolor
+      mistune
+      numpy
+      pillow
+      pyaudio
+      pycodec2
+      qrcode
+      rns
+      sh
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isLinux [
+      pycodec2
+      pyaudio
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isDarwin [
+      pyobjus
+    ];
+
+  pythonImportsCheck = [ "sbapp" ];
+
+  nativeCheckInputs = [
+    versionCheckHook
+  ];
+  versionCheckProgramArg = [ "--version" ];
+
+  meta = {
+    changelog = "https://github.com/markqvist/Sideband/releases/tag/${finalAttrs.version}";
+    description = "LXMF client allowing you to communicate with people or LXMF-compatible systems over Reticulum networks";
+    homepage = "https://github.com/markqvist/Sideband";
+    license = lib.licenses.cc-by-nc-sa-40;
+    maintainers = with lib.maintainers; [
+      drupol
+    ];
+    mainProgram = "sideband";
+  };
+})
