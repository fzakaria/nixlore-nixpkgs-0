From: "Phillip Seeber" <phillip.seeber@uni-jena.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] integratorxx: init at 0-unstable-2025-09-09
Date: Wed, 24 Sep 2025 12:14:59 +0000
Message-ID: <445777.patch.81951e6dd6b5@nixpkgs.nixlore.dev>
In-Reply-To: <445777@nixpkgs.nixlore.dev>
References: <445777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445777/commits/81951e6dd6b5c4a5e71a47f6c82000012e407e48
X-GitHub-Login: sheepforce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/in/integratorxx/package.nix | 39 ++++++++++++++++++++++++
 1 file changed, 39 insertions(+)
 create mode 100644 pkgs/by-name/in/integratorxx/package.nix

diff --git a/pkgs/by-name/in/integratorxx/package.nix b/pkgs/by-name/in/integratorxx/package.nix
new file mode 100644
index 000000000000..69d95306991b
--- /dev/null
+++ b/pkgs/by-name/in/integratorxx/package.nix
@@ -0,0 +1,39 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitHub,
+  cmake,
+  catch2_3,
+}:
+
+stdenv.mkDerivation {
+  pname = "integratorxx";
+  version = "0-unstable-2025-09-09";
+
+  src = fetchFromGitHub {
+    owner = "wavefunction91";
+    repo = "IntegratorXX";
+    rev = "1369be58d7a3235dac36d75dd964fef058830622";
+    hash = "sha256-+ZThFqJ9Z1aTpwoVIbnAZ7VkFVdHxpjpnylYVxtB6jA=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+  ];
+
+  cmakeFlags = [
+    (lib.cmakeBool "BUILD_SHARED_LIBS" (!stdenv.hostPlatform.isStatic))
+  ];
+
+  checkInputs = [ catch2_3 ];
+
+  doCheck = true;
+
+  meta = {
+    description = "Reusable DFT Grids for the Masses";
+    homepage = "https://github.com/wavefunction91/IntegratorXX";
+    license = lib.licenses.bsd3;
+    platforms = lib.platforms.linux;
+    maintainers = [ lib.maintainers.sheepforce ];
+  };
+}
