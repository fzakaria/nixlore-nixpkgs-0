From: "eymeric" <hatchchien@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ratatouille-lv2: init at 0.9.11
Date: Sun, 31 May 2026 21:32:49 +0000
Message-ID: <526514.patch.1a551cb15cb8@nixpkgs.nixlore.dev>
In-Reply-To: <526514@nixpkgs.nixlore.dev>
References: <526514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526514/commits/1a551cb15cb895083b8ca4bb2c21664ff2c49fcf
X-GitHub-Login: hatch01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: gemini-cli Gemini 3
---
 pkgs/by-name/ra/ratatouille-lv2/package.nix | 65 +++++++++++++++++++++
 1 file changed, 65 insertions(+)
 create mode 100644 pkgs/by-name/ra/ratatouille-lv2/package.nix

diff --git a/pkgs/by-name/ra/ratatouille-lv2/package.nix b/pkgs/by-name/ra/ratatouille-lv2/package.nix
new file mode 100644
index 000000000000..22c9bc0fa762
--- /dev/null
+++ b/pkgs/by-name/ra/ratatouille-lv2/package.nix
@@ -0,0 +1,65 @@
+{
+  cairo,
+  fetchFromGitHub,
+  lib,
+  libx11,
+  libjack2,
+  libsndfile,
+  lv2,
+  pkg-config,
+  stdenv,
+  xorgproto,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "ratatouille-lv2";
+  version = "0.9.11";
+
+  src = fetchFromGitHub {
+    owner = "brummer10";
+    repo = "Ratatouille.lv2";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-mig3yUGSNz1xuyz6ljKqJUjNqmEcsbXSH1vTxTGdOFk=";
+    fetchSubmodules = true;
+  };
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    pkg-config
+  ];
+
+  buildInputs = [
+    libx11
+    xorgproto
+    cairo
+    lv2
+    libsndfile
+    libjack2
+  ];
+
+  makeFlags = [
+    "PREFIX=$(out)"
+    "INSTALL_DIR=$(out)/lib/lv2"
+    "EXE_INSTALL_DIR=$(out)/bin"
+    "CLAP_INSTAL_DIR=$(out)/lib/clap"
+    "VST2_INSTAL_DIR=$(out)/lib/vst"
+    "user=root"
+    "STRIP=:"
+  ];
+
+  postPatch = ''
+    substituteInPlace Ratatouille/makefile \
+      --replace-fail "-flto=auto" ""
+  '';
+
+  meta = {
+    homepage = "https://github.com/brummer10/Ratatouille.lv2";
+    description = "Neural Amp Modeler LV2 plugin";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ eymeric ];
+    platforms = lib.platforms.linux;
+    mainProgram = "Ratatouille";
+  };
+})
