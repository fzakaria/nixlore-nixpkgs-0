From: "Christoph Heiss" <christoph@c8h4.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] gavl: init at 2.0.1
Date: Fri, 22 May 2026 14:31:54 +0000
Message-ID: <523055.patch.130e036342e6@nixpkgs.nixlore.dev>
In-Reply-To: <523055@nixpkgs.nixlore.dev>
References: <523055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523055/commits/130e036342e6349c011ef686790c42b09caf1a6f
X-GitHub-Login: christoph-heiss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Christoph Heiss <christoph@c8h4.io>
---
 pkgs/by-name/ga/gavl/package.nix | 63 ++++++++++++++++++++++++++++++++
 1 file changed, 63 insertions(+)
 create mode 100644 pkgs/by-name/ga/gavl/package.nix

diff --git a/pkgs/by-name/ga/gavl/package.nix b/pkgs/by-name/ga/gavl/package.nix
new file mode 100644
index 000000000000..28795135436f
--- /dev/null
+++ b/pkgs/by-name/ga/gavl/package.nix
@@ -0,0 +1,63 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  autoreconfHook,
+  pkg-config,
+  nettle,
+  gnutls,
+  libdrm,
+  libGL,
+  libpng,
+  testers,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "gavl";
+  version = "2.0.1";
+
+  src = fetchFromGitHub {
+    owner = "bplaum";
+    repo = "gavl";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-nvgBsUiSF6+voMzo5XRWHig2Iq8DD2hVV5hWodGxgQo=";
+  };
+
+  __structuredAttrs = true;
+  strictDeps = true;
+  enableParallelBuilding = true;
+
+  configureFlags = [
+    # disable -march=native
+    (lib.withFeatureAs true "cpuflags" "none")
+  ];
+
+  nativeBuildInputs = [
+    autoreconfHook
+    pkg-config
+  ];
+
+  buildInputs = [
+    nettle
+    gnutls
+    libdrm
+    libGL
+    libpng
+  ];
+
+  doCheck = true;
+
+  passthru.tests.pkg-config = testers.hasPkgConfigModules {
+    package = finalAttrs.finalPackage;
+    versionCheck = true;
+  };
+
+  meta = {
+    homepage = "https://github.com/bplaum/gavl";
+    description = "Support library for other packages of the gmerlin project";
+    license = lib.licenses.gpl2Plus;
+    maintainers = [ lib.maintainers.christoph-heiss ];
+    platforms = lib.platforms.linux;
+    pkgConfigModules = [ "gavl" ];
+  };
+})
