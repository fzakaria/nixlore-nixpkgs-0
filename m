From: "Kiran Shila" <me@kiranshila.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] libsakura: init at 5.3.2
Date: Tue, 07 Apr 2026 17:51:24 +0000
Message-ID: <507670.patch.0baef0b1ad04@nixpkgs.nixlore.dev>
In-Reply-To: <507670@nixpkgs.nixlore.dev>
References: <507670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507670/commits/0baef0b1ad0412d171bbf2baf56568b315c1dc6e
X-GitHub-Login: activexray
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libsakura/package.nix | 49 +++++++++++++++++++++++++++
 1 file changed, 49 insertions(+)
 create mode 100644 pkgs/by-name/li/libsakura/package.nix

diff --git a/pkgs/by-name/li/libsakura/package.nix b/pkgs/by-name/li/libsakura/package.nix
new file mode 100644
index 000000000000..93183b65c521
--- /dev/null
+++ b/pkgs/by-name/li/libsakura/package.nix
@@ -0,0 +1,49 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  eigen,
+  fftw,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "libsakura";
+  version = "5.3.2";
+
+  src = fetchFromGitHub {
+    owner = "tnakazato";
+    repo = "sakura";
+    tag = "${finalAttrs.pname}-${finalAttrs.version}";
+    hash = "sha256-QkVZXb9m4iMTeFYUOK1u+9HM0oMu48bwe7AovafanVU=";
+  };
+
+  sourceRoot = "${finalAttrs.src.name}/${finalAttrs.pname}";
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  nativeBuildInputs = [
+    cmake
+  ];
+
+  buildInputs = [
+    eigen
+    fftw
+  ];
+
+  cmakeFlags = [
+    (lib.cmakeFeature "SIMD_ARCH" "GENERIC")
+    (lib.cmakeBool "PYTHON_BINDING" false)
+    (lib.cmakeBool "BUILD_DOC" false)
+    (lib.cmakeBool "ENABLE_TEST" false)
+  ];
+
+  meta = {
+    homepage = "https://tnakazato.github.io/sakura/";
+    changelog = "https://github.com/tnakazato/sakura/releases/tag/${finalAttrs.pname}-${finalAttrs.version}";
+    description = "Thread-safe library for signal processing in radio astronomy";
+    maintainers = with lib.maintainers; [ kiranshila ];
+    license = lib.licenses.lgpl3Plus;
+    platforms = lib.platforms.unix;
+  };
+})
