From: "SchweGELBin" <abramjannikmichael06@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/13] uitest: init at 0-unstable-2024-05-26
Date: Sat, 11 Oct 2025 19:31:20 +0000
Message-ID: <451098.patch.ba8b10fc811f@nixpkgs.nixlore.dev>
In-Reply-To: <451098@nixpkgs.nixlore.dev>
References: <451098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451098/commits/ba8b10fc811f1a0852e4c3341155bdffdeac479b
X-GitHub-Login: SchweGELBin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ui/uitest/package.nix | 34 ++++++++++++++++++++++++++++++
 1 file changed, 34 insertions(+)
 create mode 100644 pkgs/by-name/ui/uitest/package.nix

diff --git a/pkgs/by-name/ui/uitest/package.nix b/pkgs/by-name/ui/uitest/package.nix
new file mode 100644
index 000000000000..9eff2ef5b47f
--- /dev/null
+++ b/pkgs/by-name/ui/uitest/package.nix
@@ -0,0 +1,34 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitHub,
+  cmake,
+  tinycmmc,
+}:
+
+stdenv.mkDerivation {
+  pname = "uitest";
+  version = "0-unstable-2024-05-26";
+
+  src = fetchFromGitHub {
+    owner = "Grumbel";
+    repo = "uitest";
+    rev = "d845427140cbcbce99bb6c72919199ac5f033784";
+    sha256 = "sha256-xD2Ecs9hW3lcQW6RNcjVhGX/eor2RbCHHXohTafC9y0=";
+  };
+
+  nativeBuildInputs = [ cmake ];
+  buildInputs = [ tinycmmc ];
+
+  postPatch = ''
+    substituteInPlace CMakeLists.txt \
+      --replace-fail "cmake_minimum_required(VERSION 3.0)" "cmake_minimum_required(VERSION 3.10)"
+  '';
+
+  meta = {
+    description = "Simple testing framework for interactive tests";
+    maintainers = [ lib.maintainers.SchweGELBin ];
+    platforms = lib.platforms.linux;
+    license = lib.licenses.gpl3;
+  };
+}
