From: "Nolan Darilek" <nolan@thewordnerd.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] accesskit-c: init at 0.18.0
Date: Sun, 28 Dec 2025 15:28:28 +0000
Message-ID: <474821.patch.0d5214123ab2@nixpkgs.nixlore.dev>
In-Reply-To: <474821@nixpkgs.nixlore.dev>
References: <474821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474821/commits/0d5214123ab26d17bd1470bd9b8b02e378b13891
X-GitHub-Login: ndarilek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

C bindings for the AccessKit accessibility toolkit, providing
cross-platform accessibility infrastructure for GUI toolkits.
---
 pkgs/by-name/ac/accesskit-c/package.nix | 64 +++++++++++++++++++++++++
 1 file changed, 64 insertions(+)
 create mode 100644 pkgs/by-name/ac/accesskit-c/package.nix

diff --git a/pkgs/by-name/ac/accesskit-c/package.nix b/pkgs/by-name/ac/accesskit-c/package.nix
new file mode 100644
index 000000000000..1b601f6efa96
--- /dev/null
+++ b/pkgs/by-name/ac/accesskit-c/package.nix
@@ -0,0 +1,64 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  corrosion,
+  rustPlatform,
+  cargo,
+  rustc,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "accesskit-c";
+  version = "0.18.0";
+
+  src = fetchFromGitHub {
+    owner = "AccessKit";
+    repo = "accesskit-c";
+    tag = finalAttrs.version;
+    hash = "sha256-fIzGY8PkQV0Xen0kdBHHNEEczBdLRY9TL5aOY7oz4V4=";
+  };
+
+  cargoDeps = rustPlatform.fetchCargoVendor {
+    inherit (finalAttrs) src;
+    hash = "sha256-P0MRRhVg13cmPJFSK+WA05sT0Mpy9Kzyyr/vxFjZTX0=";
+  };
+
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    cmake
+    rustPlatform.cargoSetupHook
+    cargo
+    rustc
+  ];
+
+  cmakeFlags = [
+    (lib.cmakeFeature "FETCHCONTENT_SOURCE_DIR_CORROSION" "${corrosion.src}")
+  ];
+
+  preConfigure = ''
+    substituteInPlace accesskit.cmake \
+      --replace-fail 'set(ACCESSKIT_INCLUDE_DIR' 'set(ACCESSKIT_INCLUDE_DIR "''${CMAKE_INSTALL_PREFIX}/include" CACHE PATH "")  #' \
+      --replace-fail 'set(ACCESSKIT_LIBRARIES_DIR' 'set(ACCESSKIT_LIBRARIES_DIR "''${CMAKE_INSTALL_PREFIX}/lib" CACHE PATH "")  #'
+  '';
+
+  postInstall = ''
+    install -Dm644 $src/include/accesskit.h $out/include/accesskit.h
+    mv $out/lib/static/* $out/lib/
+    mv $out/lib/shared/* $out/lib/
+    rmdir $out/lib/static $out/lib/shared
+  '';
+
+  meta = {
+    description = "C bindings for the AccessKit accessibility toolkit";
+    homepage = "https://github.com/AccessKit/accesskit-c";
+    license = with lib.licenses; [
+      mit
+      asl20
+    ];
+    maintainers = with lib.maintainers; [ ndarilek ];
+    platforms = lib.platforms.unix;
+  };
+})
