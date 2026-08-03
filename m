From: "nick-linux8" <nick.stationengineer@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gavl: init at 2.0.1
Date: Mon, 03 Aug 2026 08:24:12 +0000
Message-ID: <548723.patch.cb9c39d4659b@nixpkgs.nixlore.dev>
In-Reply-To: <548723@nixpkgs.nixlore.dev>
References: <548723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548723/commits/cb9c39d4659b2c9f9f969c76b5cf06bd24f53a69
X-GitHub-Login: nick-linux8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ga/gavl/package.nix | 56 ++++++++++++++++++++++++++++++++
 1 file changed, 56 insertions(+)
 create mode 100644 pkgs/by-name/ga/gavl/package.nix

diff --git a/pkgs/by-name/ga/gavl/package.nix b/pkgs/by-name/ga/gavl/package.nix
new file mode 100644
index 000000000000..32a6d6f3237b
--- /dev/null
+++ b/pkgs/by-name/ga/gavl/package.nix
@@ -0,0 +1,56 @@
+{
+  autoreconfHook,
+  doxygen,
+  fetchFromGitHub,
+  gnutls,
+  lib,
+  libdrm,
+  libGL,
+  libGLU,
+  libpng,
+  nettle,
+  pkg-config,
+  stdenv,
+  zlib,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "gavl";
+  version = "2.0.1";
+
+  src = fetchFromGitHub {
+    owner = "bplaum";
+    repo = "gavl";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-nvgBsUiSF6+voMzo5XRWHig2Iq8DD2hVV5hWodGxgQo=";
+  };
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  nativeBuildInputs = [
+    autoreconfHook
+    doxygen
+    pkg-config
+  ];
+
+  buildInputs = [
+    gnutls
+    libdrm
+    libGL
+    libGLU
+    libpng
+    nettle
+    zlib
+  ];
+
+  meta = {
+    description = "Low level library for handling uncompressed audio and video data";
+    homepage = "https://github.com/bplaum/gavl";
+    license = lib.licenses.gpl2Plus;
+    maintainers = with lib.maintainers; [
+      nick-linux
+    ];
+    platforms = lib.platforms.unix;
+  };
+})
