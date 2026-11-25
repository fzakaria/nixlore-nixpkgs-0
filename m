From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] libc7zip: init at 1.10.0
Date: Wed, 25 Nov 2026 23:39:55 +0000
Message-ID: <593344.patch.d6077d5c4c75@nixpkgs.nixlore.dev>
In-Reply-To: <593344@nixpkgs.nixlore.dev>
References: <593344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593344/commits/d6077d5c4c750f12488c0209e238c11d68ec73fa
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/li/libc7zip/package.nix | 70 ++++++++++++++++++++++++++++
 1 file changed, 70 insertions(+)
 create mode 100644 pkgs/by-name/li/libc7zip/package.nix

diff --git a/pkgs/by-name/li/libc7zip/package.nix b/pkgs/by-name/li/libc7zip/package.nix
new file mode 100644
index 000000000000..be1a0e4fcfb5
--- /dev/null
+++ b/pkgs/by-name/li/libc7zip/package.nix
@@ -0,0 +1,70 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  _7zz,
+  cmake,
+  nix-update-script,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "libc7zip";
+  version = "1.10.0";
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchFromGitHub {
+    owner = "itchio";
+    repo = "libc7zip";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-dh761z1PK+G76r/cn0MV+kW2uaCPpK79jtYJ7fN1IdQ=";
+  };
+
+  postPatch = ''
+    substituteInPlace vendor/lib7zip/CMakeLists.txt \
+      --replace-fail 'URL ''${UPSTREAM_SRC_URL}' 'URL ${_7zz.src}'
+    substituteInPlace vendor/lib7zip/Lib7Zip/OSFunctions_UnixLike.cpp \
+      --replace-fail 'DirName(SelfPath()) + "/" +' '"${lib.getLib _7zz}/lib/" +'
+  '';
+
+  nativeBuildInputs = [ cmake ];
+
+  cmakeFlags = [ (lib.cmakeBool "BUILD_TESTS" finalAttrs.finalPackage.doCheck) ];
+
+  doCheck = true;
+
+  checkPhase = ''
+    runHook preCheck
+
+    ctest --test-dir test --output-on-failure --no-tests=error
+
+    runHook postCheck
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm755 -t $out/lib libc7zip${stdenv.hostPlatform.extensions.sharedLibrary}
+    install -Dm644 -t $out/include ../include/libc7zip.h
+
+    runHook postInstall
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "C interface to lib7zip, used by butler to extract archives";
+    homepage = "https://github.com/itchio/libc7zip";
+    changelog = "https://github.com/itchio/libc7zip/releases/tag/${finalAttrs.src.tag}";
+    license =
+      with lib.licenses;
+      AND [
+        mit
+        lgpl21Plus
+        mpl20
+      ];
+    maintainers = with lib.maintainers; [ keenanweaver ];
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
+  };
+})
