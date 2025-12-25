From: "azahi" <azat@bahawi.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] libsquish: init at 1.15
Date: Thu, 25 Dec 2025 04:18:19 +0000
Message-ID: <474005.patch.0b213f9c5de7@nixpkgs.nixlore.dev>
In-Reply-To: <474005@nixpkgs.nixlore.dev>
References: <474005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474005/commits/0b213f9c5de79a87b1f033b5e61f1285d61b56df
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libsquish/package.nix | 47 +++++++++++++++++++++++++++
 1 file changed, 47 insertions(+)
 create mode 100644 pkgs/by-name/li/libsquish/package.nix

diff --git a/pkgs/by-name/li/libsquish/package.nix b/pkgs/by-name/li/libsquish/package.nix
new file mode 100644
index 000000000000..e62af249fa52
--- /dev/null
+++ b/pkgs/by-name/li/libsquish/package.nix
@@ -0,0 +1,47 @@
+{
+  cmake,
+  fetchurl,
+  lib,
+  libpng,
+  ninja,
+  stdenv,
+  zlib,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "libsquish";
+  version = "1.15";
+
+  src = fetchurl {
+    url = "mirror://sourceforge/project/libsquish/libsquish-${finalAttrs.version}.tgz";
+    hash = "sha256-YoeW7rpgiGYYOmHQgNRpZ8ndpnI7wKPsUjJMhdIUcmk=";
+  };
+  sourceRoot = ".";
+
+  nativeBuildInputs = [
+    cmake
+    ninja
+  ];
+
+  buildInputs = [
+    libpng
+    zlib
+  ];
+
+  cmakeFlags = [
+    (lib.cmakeBool "BUILD_SHARED_LIBS" true)
+    (lib.cmakeFeature "CMAKE_POLICY_VERSION_MINIMUM" "3.5")
+  ];
+
+  meta = {
+    description = "Library for compressing images with the DXT/S3TC standard";
+    longDescription = ''
+      The libSquish library compresses images with the DXT standard (also known
+      as S3TC). This standard is mainly used by OpenGL and DirectX for the lossy
+      compression of RGBA textures.
+    '';
+    homepage = "https://libsquish.sourceforge.io";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.azahi ];
+    platforms = lib.platforms.all;
+  };
+})
