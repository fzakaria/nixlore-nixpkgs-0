From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] kcc: 7.5.1 -> 8.0.4, fix wrapping, use pyproject = true
Date: Fri, 18 Jul 2025 13:32:11 +0000
Message-ID: <426382.patch.d9cac53478ae@nixpkgs.nixlore.dev>
In-Reply-To: <426382@nixpkgs.nixlore.dev>
References: <426382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426382/commits/d9cac53478aed00c84bcee044ab252fe8fac78b9
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/kc/kcc/package.nix | 40 ++++++++++++++++++++++-----------
 1 file changed, 27 insertions(+), 13 deletions(-)

diff --git a/pkgs/by-name/kc/kcc/package.nix b/pkgs/by-name/kc/kcc/package.nix
index 9d3eac75c343..737357e62116 100644
--- a/pkgs/by-name/kc/kcc/package.nix
+++ b/pkgs/by-name/kc/kcc/package.nix
@@ -1,44 +1,58 @@
 {
-  stdenv,
   lib,
-  qt6,
+  python3,
   fetchFromGitHub,
+
+  qt6,
+  archiveSupport ? true,
   p7zip,
+
   versionCheckHook,
   nix-update-script,
-  python3,
-  archiveSupport ? true,
 }:
+
 python3.pkgs.buildPythonApplication rec {
   pname = "kcc";
-  version = "7.5.1";
-  format = "setuptools";
+  version = "8.0.4";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "ciromattia";
     repo = "kcc";
     tag = "v${version}";
-    hash = "sha256-XB+xss/QiZuo6gWphyjFh9DO74O5tNqfX5LUzsa4gqo=";
+    hash = "sha256-8rnuSGlfwH5AVp8GQn3RTtiTYFdTNp7Wqq+ATibpkNA=";
   };
 
   nativeBuildInputs = [ qt6.wrapQtAppsHook ];
 
-  buildInputs = [ qt6.qtbase ] ++ lib.optionals stdenv.hostPlatform.isLinux [ qt6.qtwayland ];
-  propagatedBuildInputs = with python3.pkgs; [
-    packaging
+  buildInputs = [ qt6.qtbase ];
+
+  build-system = with python3.pkgs; [ setuptools ];
+
+  dependencies = with python3.pkgs; [
+    packaging # undeclared dependency
+    pyside6
     pillow
     psutil
     python-slugify
     raven
     requests
-    natsort
     mozjpeg_lossless_optimization
+    natsort
     distro
-    pyside6
     numpy
   ];
 
-  qtWrapperArgs = lib.optionals archiveSupport [ ''--prefix PATH : ${lib.makeBinPath [ p7zip ]}'' ];
+  # Note: python scripts wouldn't get wrapped anyway, but let's be explicit about it
+  dontWrapQtApps = true;
+
+  makeWrapperArgs =
+    [
+      "\${qtWrapperArgs[@]}"
+    ]
+    ++ lib.optionals archiveSupport [
+      ''--prefix PATH : ${lib.makeBinPath [ p7zip ]}''
+    ];
 
   nativeInstallCheckInputs = [ versionCheckHook ];
   versionCheckProgram = "${placeholder "out"}/bin/kcc-c2e";
