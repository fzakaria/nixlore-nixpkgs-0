From: "Thomas Butter" <tbutter@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gavl: init at 2.0.1
Date: Sun, 10 May 2026 20:14:46 +0000
Message-ID: <518832.patch.05f5cb5851a4@nixpkgs.nixlore.dev>
In-Reply-To: <518832@nixpkgs.nixlore.dev>
References: <518832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518832/commits/05f5cb5851a4aaded42e60c9dc4d8ac753a67e81
X-GitHub-Login: tbutter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ga/gavl/package.nix | 57 ++++++++++++++++++++++++++++++++
 1 file changed, 57 insertions(+)
 create mode 100644 pkgs/by-name/ga/gavl/package.nix

diff --git a/pkgs/by-name/ga/gavl/package.nix b/pkgs/by-name/ga/gavl/package.nix
new file mode 100644
index 000000000000..c7da9e6e4e24
--- /dev/null
+++ b/pkgs/by-name/ga/gavl/package.nix
@@ -0,0 +1,57 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  pkg-config,
+  autoreconfHook,
+  nettle,
+  gnutls,
+  libpng,
+  libdrm,
+  libva,
+  libGL,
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
+  nativeBuildInputs = [
+    pkg-config
+    autoreconfHook
+  ];
+
+  buildInputs = [
+    nettle
+    gnutls
+    libpng
+    libdrm
+    libva
+    libGL
+  ];
+
+  configureFlags = [
+    "--without-doxygen"
+    "--with-cpuflags=none"
+  ];
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  makeFlags = [ "LDFLAGS=-lm" ];
+
+  meta = {
+    description = "Gmerlin Audio Video Library";
+    homepage = "https://github.com/bplaum/gavl";
+    license = lib.licenses.gpl2Plus;
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ tbutter ];
+  };
+})
