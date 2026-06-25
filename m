From: "Nidhish Chauhan" <solemnsquire@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fbpdf: init at 2025-01-25
Date: Thu, 25 Jun 2026 13:11:41 +0000
Message-ID: <535271.patch.7d7f17a8486a@nixpkgs.nixlore.dev>
In-Reply-To: <535271@nixpkgs.nixlore.dev>
References: <535271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535271/commits/7d7f17a8486a7dcd0cb2b080ecb20bc05bc9077a
X-GitHub-Login: yet-another-npc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fb/fbpdf/package.nix | 73 +++++++++++++++++++++++++++++++
 1 file changed, 73 insertions(+)
 create mode 100644 pkgs/by-name/fb/fbpdf/package.nix

diff --git a/pkgs/by-name/fb/fbpdf/package.nix b/pkgs/by-name/fb/fbpdf/package.nix
new file mode 100644
index 000000000000..c4aa8a5bddb8
--- /dev/null
+++ b/pkgs/by-name/fb/fbpdf/package.nix
@@ -0,0 +1,73 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  pkg-config,
+  mupdf,
+  djvulibre,
+  libjpeg,
+  poppler,
+  installShellFiles,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "fbpdf";
+  version = "0-unstable-2025-01-25";
+
+  src = fetchFromGitHub {
+    owner = "aligrudi";
+    repo = "fbpdf";
+    rev = "6a0d77f06f6f03085a5b786d1feb8a041318b30a";
+    hash = "sha256-7NlOiPaGradi+brjd5X9IjvEGbWdTTTQ+PMAx6xw0Uk=";
+  };
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    pkg-config
+    installShellFiles
+  ];
+
+  buildInputs = [
+    mupdf
+    djvulibre
+    libjpeg
+    poppler
+  ];
+
+  #nixpkg's mupdf exposes a single shared libmupdf while fbpdf's upstream
+  #Makefile links against older split mupdf libraries (libmupdf-third,
+  #libmupdf-pkcs7, libmupdf-threads). Patch the link flags to match
+  #current nixpkgs mupdf.
+  postPatch = ''
+    substituteInPlace Makefile  \
+      --replace-fail "-lmupdf -lmupdf-third -lmupdf-pkcs7 -lmupdf-threads -lm" "-lmupdf -lm"
+  '';
+
+  buildFlags = [
+    "fbpdf"
+    "fbdjvu"
+    "fbpdf2"
+  ];
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm755 fbpdf $out/bin/fbpdf
+    install -Dm755 fbdjvu $out/bin/fbdjvu
+    install -Dm755 fbpdf2 $out/bin/fbpdf2
+    installManPage fbpdf.1
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Linux framebuffer PDF, DjVu, EPUB, XPS, and CBZ viewer";
+    homepage = "https://github.com/aligrudi/fbpdf";
+    mainProgram = "fbpdf";
+    platforms = lib.platforms.linux;
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ castorNova2 ];
+  };
+})
