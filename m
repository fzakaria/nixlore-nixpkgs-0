From: "SZanko" <szanko_dev@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] rapidcsv: init at 8.89
Date: Sun, 12 Oct 2025 13:29:17 +0000
Message-ID: <451345.patch.c52421c27184@nixpkgs.nixlore.dev>
In-Reply-To: <451345@nixpkgs.nixlore.dev>
References: <451345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451345/commits/c52421c27184696ad7a86aa81191ba6d6734cff9
X-GitHub-Login: SZanko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ra/rapidcsv/package.nix | 29 ++++++++++++++++++++++++++++
 1 file changed, 29 insertions(+)
 create mode 100644 pkgs/by-name/ra/rapidcsv/package.nix

diff --git a/pkgs/by-name/ra/rapidcsv/package.nix b/pkgs/by-name/ra/rapidcsv/package.nix
new file mode 100644
index 000000000000..5f2c81bc0fe6
--- /dev/null
+++ b/pkgs/by-name/ra/rapidcsv/package.nix
@@ -0,0 +1,29 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "rapidcsv";
+  version = "8.89";
+
+  src = fetchFromGitHub {
+    owner = "d99kris";
+    repo = "rapidcsv";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-Xs9dNpOU6ZcbYX9AfkWkwMb/Bc7s2GTMUTDOBaO7VDM=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+  ];
+
+  meta = {
+    description = "C++ CSV parser library";
+    homepage = "https://github.com/d99kris/rapidcsv";
+    license = lib.licenses.bsd3;
+    maintainers = [ lib.maintainers.szanko ];
+    platforms = lib.platforms.all;
+  };
+})
