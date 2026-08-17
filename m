From: "eymeric" <hatchchien@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] neuralrack: init at 0.4.1
Date: Mon, 17 Aug 2026 03:34:52 +0000
Message-ID: <553515.patch.d9b566687ae2@nixpkgs.nixlore.dev>
In-Reply-To: <553515@nixpkgs.nixlore.dev>
References: <553515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553515/commits/d9b566687ae29da9b58b708e524b00929061bb37
X-GitHub-Login: hatch01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/neuralrack/package.nix | 69 ++++++++++++++++++++++++++
 1 file changed, 69 insertions(+)
 create mode 100644 pkgs/by-name/ne/neuralrack/package.nix

diff --git a/pkgs/by-name/ne/neuralrack/package.nix b/pkgs/by-name/ne/neuralrack/package.nix
new file mode 100644
index 000000000000..e68ce5ccc0f9
--- /dev/null
+++ b/pkgs/by-name/ne/neuralrack/package.nix
@@ -0,0 +1,69 @@
+{
+  alsa-lib,
+  cairo,
+  fetchFromGitHub,
+  lib,
+  libjack2,
+  libsndfile,
+  libx11,
+  lv2,
+  pkg-config,
+  stdenv,
+  xorgproto,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "neuralrack";
+  version = "0.4.1";
+
+  src = fetchFromGitHub {
+    owner = "brummer10";
+    repo = "NeuralRack";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-60b18rAj4Za0H1lzPzvRYQdLFMYCBkKGMmSYJGBOaIQ=";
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
+    alsa-lib
+    cairo
+    libjack2
+    libsndfile
+    libx11
+    lv2
+    xorgproto
+  ];
+
+  makeFlags = [
+    "PREFIX=$(out)"
+    "INSTALL_DIR=$(out)/lib/lv2"
+    "EXE_INSTALL_DIR=$(out)/bin"
+    "CLAP_INSTAL_DIR=$(out)/lib/clap"
+    "VST2_INSTAL_DIR=$(out)/lib/vst"
+    "VST3_INSTALL_DIR=$(out)/lib/vst3"
+    "VST3_INSTAL_DIR=$(out)/lib/vst3"
+    "user=root"
+    "STRIP=:"
+  ];
+
+  postPatch = ''
+    substituteInPlace NeuralRack/makefile \
+      --replace-fail "-flto=auto" ""
+  '';
+
+  meta = {
+    homepage = "https://github.com/brummer10/NeuralRack";
+    description = "Neural Model and Impulse Response (IR) File loader";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ eymeric ];
+    platforms = lib.platforms.linux;
+    mainProgram = "Neuralrack";
+  };
+})
