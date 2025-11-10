From: "noiioiu" <noiioiu@cocaine.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] regina-normal: init at 7.4 Co-authored-by: Alex Epelde <alex@epelde.net>
Date: Mon, 10 Nov 2025 21:04:43 +0000
Message-ID: <460474.patch.524c8d87ad4c@nixpkgs.nixlore.dev>
In-Reply-To: <460474@nixpkgs.nixlore.dev>
References: <460474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460474/commits/524c8d87ad4c3706b820894f95a4733972389a9d
X-GitHub-Login: alejo7797
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/regina-normal/package.nix | 94 +++++++++++++++++++++++
 pkgs/top-level/python-packages.nix        |  2 +
 2 files changed, 96 insertions(+)
 create mode 100644 pkgs/by-name/re/regina-normal/package.nix

diff --git a/pkgs/by-name/re/regina-normal/package.nix b/pkgs/by-name/re/regina-normal/package.nix
new file mode 100644
index 000000000000..374dc2674085
--- /dev/null
+++ b/pkgs/by-name/re/regina-normal/package.nix
@@ -0,0 +1,94 @@
+{
+  lib,
+  stdenv,
+  hexdump,
+  locale,
+  fetchurl,
+  python3,
+  cmake,
+  doxygen,
+  gmp,
+  graphviz,
+  libxml2,
+  libxslt,
+  perl,
+  pkg-config,
+  qt6,
+  shared-mime-info,
+  lmdb,
+  databaseLibrary ? lmdb, # can be built with tokyocabinet instead
+  highDim ? false, # whether or not to include triangulations of dimension 9-15
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "regina-normal";
+  version = "7.4";
+
+  # Signed source tarball
+  src = fetchurl {
+    url =
+      with finalAttrs;
+      "https://github.com/regina-normal/regina/releases/download/regina-${version}/regina-${version}.tar.gz";
+    hash = "sha256-S4qC4cvReB/Fj7YAuisYPRLuQ0xfJwhNwGtyKp4/anY=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    doxygen
+    libxslt
+    pkg-config
+    qt6.wrapQtAppsHook
+  ];
+
+  buildInputs = [
+    databaseLibrary
+    gmp
+    graphviz
+    libxml2
+    perl
+    python3
+    qt6.qtbase
+    qt6.qtsvg
+    shared-mime-info
+  ];
+
+  prePatch = ''
+    substituteInPlace python/regina/CMakeLists.txt \
+      --replace-fail '$ENV{DESTDIR}''${Python_SITELIB}' "${placeholder "out"}/${python3.sitePackages}"
+    patchShebangs utils/testsuite/*.{in,test,sh} python/testsuite/test*.in python/regina-python.in
+  '';
+
+  cmakeFlags = [
+    "-DREGINA_INSTALL_TYPE=XDG"
+    "-DPYLIBDIR=${placeholder "out"}/${python3.sitePackages}"
+  ]
+  ++ lib.optionals highDim [ "-DHIGHDIM=1" ];
+
+  preFixup = ''
+    qtWrapperArgs+=(--set-default REGINA_PYLIBDIR "$out/${python3.sitePackages}")
+  '';
+
+  postFixup = ''
+    # wrapQtAppsHook ignores files that are non-ELF executables
+    wrapProgram $out/bin/regina-python \
+      --set-default REGINA_PYLIBDIR $out/${python3.sitePackages}
+  '';
+
+  doInstallCheck = true;
+
+  nativeInstallCheckInputs = lib.optionals stdenv.hostPlatform.isDarwin [
+    hexdump
+    locale
+  ];
+
+  installCheckTarget = "test ARGS='-V'";
+
+  meta = {
+    description = "Software for low-dimensional topology";
+    mainProgram = "regina-gui";
+    homepage = "https://regina-normal.github.io";
+    changelog = "https://regina-normal.github.io/#new";
+    license = lib.licenses.gpl2Plus;
+    maintainers = with lib.maintainers; [ noiioiu ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index cd4f5b271953..a2d83db68856 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -15979,6 +15979,8 @@ self: super: with self; {
 
   regex = callPackage ../development/python-modules/regex { };
 
+  regina = toPythonModule (pkgs.regina-normal.override { python3 = python; });
+
   regional = callPackage ../development/python-modules/regional { };
 
   regress = callPackage ../development/python-modules/regress { };
