From: "Kiran Shila" <me@kiranshila.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] supernovas: init at 1.5.0
Date: Wed, 27 Aug 2025 05:35:10 +0000
Message-ID: <437400.patch.b4aac7e404df@nixpkgs.nixlore.dev>
In-Reply-To: <437400@nixpkgs.nixlore.dev>
References: <437400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437400/commits/b4aac7e404dff3d34bfb8b3d806cc9d5b63411d6
X-GitHub-Login: activexray
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update pkgs/by-name/su/supernovas/package.nix

Co-authored-by: Angel J <78835633+Iamanaws@users.noreply.github.com>
---
 pkgs/by-name/su/supernovas/package.nix | 39 ++++++++++++++++++++++++++
 1 file changed, 39 insertions(+)
 create mode 100644 pkgs/by-name/su/supernovas/package.nix

diff --git a/pkgs/by-name/su/supernovas/package.nix b/pkgs/by-name/su/supernovas/package.nix
new file mode 100644
index 000000000000..2fa6d8f09094
--- /dev/null
+++ b/pkgs/by-name/su/supernovas/package.nix
@@ -0,0 +1,39 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  calceph,
+  withCalceph ? true,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "supernovas";
+  version = "1.5.0";
+
+  src = fetchFromGitHub {
+    owner = "smithsonian";
+    repo = "supernovas";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-hv+OdLTzGp8y1yovZF+sSXiUi7bJx+a1V2ldsAHG9ME=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+  ];
+
+  buildInputs = lib.optionals withCalceph [ calceph ];
+
+  cmakeFlags = [
+    (lib.cmakeBool "BUILD_SHARED_LIBS" (!stdenv.hostPlatform.isStatic))
+    (lib.cmakeBool "ENABLE_CALCEPH" withCalceph)
+    (lib.cmakeBool "BUILD_EXAMPLES" false)
+  ];
+
+  meta = {
+    description = "High-performance astrometry library for C/C++";
+    homepage = "https://smithsonian.github.io/SuperNOVAS/";
+    license = lib.licenses.unlicense;
+    maintainers = with lib.maintainers; [ kiranshila ];
+    platforms = lib.platforms.all;
+  };
+})
