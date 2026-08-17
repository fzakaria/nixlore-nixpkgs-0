From: "eymeric" <hatchchien@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] loadbox: init at 0.1.0
Date: Mon, 17 Aug 2026 07:04:20 +0000
Message-ID: <553547.patch.ea754c7cef5d@nixpkgs.nixlore.dev>
In-Reply-To: <553547@nixpkgs.nixlore.dev>
References: <553547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553547/commits/ea754c7cef5d174e1404213ddb884922008548f1
X-GitHub-Login: hatch01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lo/loadbox/package.nix | 71 +++++++++++++++++++++++++++++
 1 file changed, 71 insertions(+)
 create mode 100644 pkgs/by-name/lo/loadbox/package.nix

diff --git a/pkgs/by-name/lo/loadbox/package.nix b/pkgs/by-name/lo/loadbox/package.nix
new file mode 100644
index 000000000000..0092e6477b36
--- /dev/null
+++ b/pkgs/by-name/lo/loadbox/package.nix
@@ -0,0 +1,71 @@
+{
+  cairo,
+  fetchFromGitHub,
+  freetype,
+  lib,
+  libx11,
+  libsndfile,
+  pkg-config,
+  stdenv,
+  xorgproto,
+  xxd,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "loadbox";
+  version = "0.1.0";
+
+  src = fetchFromGitHub {
+    owner = "brummer10";
+    repo = "LoadBox";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-dYwJOazC/osLjfVsxbFa0lRMeFXhXCAZViEWQJEKJPE=";
+    fetchSubmodules = true;
+  };
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    pkg-config
+    xxd
+  ];
+
+  buildInputs = [
+    cairo
+    freetype
+    libx11
+    libsndfile
+    xorgproto
+  ];
+
+  makeFlags = [
+    "PREFIX=$(out)"
+    "CLAP_INSTAL_DIR=$(out)/lib/clap"
+    "VST2_INSTAL_DIR=$(out)/lib/vst"
+    "VST3_INSTALL_DIR=$(out)/lib/vst3"
+    "user=root"
+    "STRIP=:"
+    "XXDI=xxd -i"
+    "HAVE_XXD=1"
+    "PKGCONFIG=$(PKG_CONFIG)"
+  ];
+
+  postPatch = ''
+    substituteInPlace LoadBox/makefile \
+      --replace-fail "-flto=auto" "" \
+      --replace-fail "pkg-config" "\$(PKGCONFIG)" \
+      --replace-fail "\$(UNAME_M)-\$(ARCH)" "\$(TARGET_ARCH)-\$(ARCH)"
+
+    substituteInPlace libxputty/Build/Makefile \
+      --replace-fail "pkg-config" "\$(PKGCONFIG)"
+  '';
+
+  meta = {
+    homepage = "https://github.com/brummer10/LoadBox";
+    description = "Stereo IR / NAM plugin";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ eymeric ];
+    platforms = lib.platforms.linux;
+  };
+})
