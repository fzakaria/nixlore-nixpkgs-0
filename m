From: "kiaru" <r_fritscheholmstrom@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] argotlunar: init at unstable-2026-08-16
Date: Sun, 23 Aug 2026 19:35:34 +0000
Message-ID: <555833.patch.743787630627@nixpkgs.nixlore.dev>
In-Reply-To: <555833@nixpkgs.nixlore.dev>
References: <555833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555833/commits/743787630627d015f2f93fd65e61f89a343d7280
X-GitHub-Login: smootswag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ar/argotlunar/package.nix | 63 ++++++++++++++++++++++++++
 1 file changed, 63 insertions(+)
 create mode 100644 pkgs/by-name/ar/argotlunar/package.nix

diff --git a/pkgs/by-name/ar/argotlunar/package.nix b/pkgs/by-name/ar/argotlunar/package.nix
new file mode 100644
index 000000000000..099b920e0ede
--- /dev/null
+++ b/pkgs/by-name/ar/argotlunar/package.nix
@@ -0,0 +1,63 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  alsa-lib,
+  freetype,
+  libxcomposite,
+  libxcursor,
+  libxext,
+  libxinerama,
+  libxrender,
+  vst2-sdk,
+}:
+
+stdenv.mkDerivation {
+  pname = "argotlunar";
+  version = "unstable-2026-08-16";
+
+  src = fetchFromGitHub {
+    owner = "smootswag";
+    repo = "argotlunar";
+    rev = "2440c12f02826bd6e563f7287a232997bc1f0313";
+    hash = "sha256-pyZV7fzwISAWZzs5A3L2nDJBjoDi1WXongRFCs9F4hg=";
+   };
+
+  strictDeps = true;
+
+  buildInputs = [
+    alsa-lib
+    freetype
+    libxcomposite
+    libxcursor
+    libxext
+    libxinerama
+    libxrender
+    vst2-sdk
+  ];
+
+  NIX_CFLAGS_COMPILE = [
+    "-fno-strict-aliasing"
+    "-Wno-error=packed"
+    "-I${vst2-sdk}"
+    "-DJUCE_USE_VSTSDK_2_4=1"
+    "-DJUCE_FORCE_USE_LEGACY_COMPATIBILITY=1"
+    "-DJUCE_PLUGINHOST_VST=1"
+    "-DJUCE_MODAL_LOOPS_PERMITTED=1"
+  ];
+
+  preBuild = ''
+    cd Builds/Linux
+  '';
+
+  installPhase = ''
+    install -Dm755 build/*.so -t "$out/lib/vst"
+  '';
+
+  meta = with lib; {
+    description = "Argotlunar VST granulizer with modern fixes";
+    homepage = "https://github.com/mourednik/argotlunar";
+    license = lib.licenses.gpl2;
+    platforms = lib.platforms.linux;
+  };
+}
