From: "SchweGELBin" <abramjannikmichael06@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/13] geomcpp: init at 0.0.0-unstable-2025-06-11
Date: Sat, 11 Oct 2025 19:31:16 +0000
Message-ID: <451098.patch.2557cfec8c57@nixpkgs.nixlore.dev>
In-Reply-To: <451098@nixpkgs.nixlore.dev>
References: <451098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451098/commits/2557cfec8c5701e1f60f6d49894f2bb261c8e286
X-GitHub-Login: SchweGELBin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ge/geomcpp/package.nix | 47 +++++++++++++++++++++++++++++
 1 file changed, 47 insertions(+)
 create mode 100644 pkgs/by-name/ge/geomcpp/package.nix

diff --git a/pkgs/by-name/ge/geomcpp/package.nix b/pkgs/by-name/ge/geomcpp/package.nix
new file mode 100644
index 000000000000..8b6f70498e80
--- /dev/null
+++ b/pkgs/by-name/ge/geomcpp/package.nix
@@ -0,0 +1,47 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitHub,
+  cmake,
+  glm,
+  gtest,
+  tinycmmc,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "geomcpp";
+  version = "0.0.0-unstable-2025-06-11";
+
+  src = fetchFromGitHub {
+    owner = "Grumbel";
+    repo = "geomcpp";
+    rev = "282e3710fbe6dacee630391e4af8ffe03181f8a9";
+    sha256 = "sha256-M4a6P6J/PBDklpOiR81Nah0STlXFI48+mQkNqMBicKQ=";
+  };
+
+  nativeBuildInputs = [ cmake ];
+  buildInputs = [
+    gtest
+    tinycmmc
+  ];
+  propagatedBuildInputs = [ glm ];
+
+  cmakeFlags = [
+    "-DWARNINGS=ON"
+    "-DWERROR=ON"
+    "-DBUILD_TESTS=ON"
+  ];
+
+  doCheck = true;
+
+  postPatch = ''
+    echo $version > VERSION
+  '';
+
+  meta = {
+    description = "Collection of point, size and rect classes";
+    maintainers = [ lib.maintainers.SchweGELBin ];
+    platforms = lib.platforms.linux;
+    license = lib.licenses.free;
+  };
+})
