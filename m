From: "SchweGELBin" <abramjannikmichael06@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/13] tinycmmc: init at 0.1.0-unstable-2025-07-21
Date: Sat, 11 Oct 2025 19:31:12 +0000
Message-ID: <451098.patch.6f4198f4320d@nixpkgs.nixlore.dev>
In-Reply-To: <451098@nixpkgs.nixlore.dev>
References: <451098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451098/commits/6f4198f4320d58ce04fb30ebfc10a267074c1577
X-GitHub-Login: SchweGELBin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ti/tinycmmc/package.nix | 27 +++++++++++++++++++++++++++
 1 file changed, 27 insertions(+)
 create mode 100644 pkgs/by-name/ti/tinycmmc/package.nix

diff --git a/pkgs/by-name/ti/tinycmmc/package.nix b/pkgs/by-name/ti/tinycmmc/package.nix
new file mode 100644
index 000000000000..796639ee45b3
--- /dev/null
+++ b/pkgs/by-name/ti/tinycmmc/package.nix
@@ -0,0 +1,27 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitHub,
+  cmake,
+}:
+
+stdenv.mkDerivation {
+  pname = "tinycmmc";
+  version = "0.1.0-unstable-2025-07-21";
+
+  src = fetchFromGitHub {
+    owner = "Grumbel";
+    repo = "tinycmmc";
+    rev = "caf1af301e388e97dca31ee7fdc12f17cff34f82";
+    sha256 = "sha256-62ykvAIfOCXH+3bF1IkR+WukeJBLcYC/4Mv3ptqAxEM=";
+  };
+
+  nativeBuildInputs = [ cmake ];
+
+  meta = {
+    description = "Tiny CMake Module Collections";
+    maintainers = [ lib.maintainers.SchweGELBin ];
+    platforms = lib.platforms.linux;
+    license = lib.licenses.zlib;
+  };
+}
