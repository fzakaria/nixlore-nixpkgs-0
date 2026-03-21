From: "Stephan" <stephan.siegl@me.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pokerstove: init at 1.1-unstable-2024-12-14
Date: Sat, 21 Mar 2026 17:32:55 +0000
Message-ID: <502000.patch.34cb733d72f8@nixpkgs.nixlore.dev>
In-Reply-To: <502000@nixpkgs.nixlore.dev>
References: <502000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502000/commits/34cb733d72f899926628b4f3ca429b5b8c6411fb
X-GitHub-Login: stephsi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/po/pokerstove/package.nix | 35 ++++++++++++++++++++++++++
 1 file changed, 35 insertions(+)
 create mode 100644 pkgs/by-name/po/pokerstove/package.nix

diff --git a/pkgs/by-name/po/pokerstove/package.nix b/pkgs/by-name/po/pokerstove/package.nix
new file mode 100644
index 000000000000..3295cff4ed47
--- /dev/null
+++ b/pkgs/by-name/po/pokerstove/package.nix
@@ -0,0 +1,35 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  boost,
+}:
+
+stdenv.mkDerivation {
+  pname = "pokerstove";
+  version = "1.1-unstable-2024-12-14";
+
+  src = fetchFromGitHub {
+    owner = "andrewprock";
+    repo = "pokerstove";
+    rev = "ae377e23cfd0cf2a5e2cdc11891a93307a30a65d";
+    hash = "sha256-7hqvd+cl6rvzvdb33+Too7XbFqMZc7FMlkKnvX/9y/o=";
+  };
+
+  nativeBuildInputs = [ cmake ];
+  buildInputs = [ boost ];
+
+  cmakeFlags = [
+    "-DBUILD_PYTHON=OFF"
+    "-DBUILD_WHEEL=OFF"
+  ];
+
+  meta = {
+    homepage = "https://github.com/andrewprock/pokerstove";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ stephsi ];
+    mainProgram = "ps-eval";
+    description = "Highly hand optimized C++ poker hand evaluation library";
+  };
+}
