From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] vapoursynth-akarin: init at 0.95
Date: Fri, 02 Aug 2024 19:11:41 +0000
Message-ID: <331833.patch.771833315302@nixpkgs.nixlore.dev>
In-Reply-To: <331833@nixpkgs.nixlore.dev>
References: <331833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331833/commits/771833315302b82d15e63eaf1c47407c723e125e
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../by-name/va/vapoursynth-akarin/package.nix | 51 +++++++++++++++++++
 1 file changed, 51 insertions(+)
 create mode 100644 pkgs/by-name/va/vapoursynth-akarin/package.nix

diff --git a/pkgs/by-name/va/vapoursynth-akarin/package.nix b/pkgs/by-name/va/vapoursynth-akarin/package.nix
new file mode 100644
index 000000000000..0c542b52a18a
--- /dev/null
+++ b/pkgs/by-name/va/vapoursynth-akarin/package.nix
@@ -0,0 +1,51 @@
+{
+  stdenv,
+  fetchFromGitHub,
+  meson,
+  cmake,
+  ninja,
+  llvmPackages_12,
+  pkg-config,
+  vapoursynth,
+  libxml2,
+  lib,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "vapoursynth-akarin";
+  version = "0.95";
+
+  src = fetchFromGitHub {
+    owner = "AkarinVS";
+    repo = "vapoursynth-plugin";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-kHB6xra5RLLI4Rm822WvL8LLqTOqtGSnWzIMeJXam2s=";
+  };
+
+  # The meson build is configured to install the library aside vapoursynth
+  preConfigure = ''
+    substituteInPlace meson.build \
+      --replace-fail "vapoursynth_dep.get_pkgconfig_variable('libdir')" "get_option('libdir')"
+  '';
+
+  nativeBuildInputs = [
+    meson
+    cmake
+    pkg-config
+    ninja
+  ];
+
+  buildInputs = [
+    llvmPackages_12.libllvm
+    vapoursynth
+    libxml2
+  ];
+
+  meta = {
+    description = "Enhanced LLVM-based std.Expr plugin for vapoursynth";
+    homepage = "https://github.com/AkarinVS/vapoursynth-plugin";
+    changelog = "https://github.com/AkarinVS/vapoursynth-plugin/releases";
+    platforms = lib.platforms.all;
+    license = lib.licenses.lgpl3;
+    maintainers = with lib.maintainers; [ sigmanificient ];
+  };
+})
