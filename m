From: "SchweGELBin" <abramjannikmichael06@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/13] xdgcpp: init at 0-unstable-2024-05-26
Date: Sat, 11 Oct 2025 19:31:22 +0000
Message-ID: <451098.patch.999175c16895@nixpkgs.nixlore.dev>
In-Reply-To: <451098@nixpkgs.nixlore.dev>
References: <451098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451098/commits/999175c168950edf026630e9cbff92e7d2a81524
X-GitHub-Login: SchweGELBin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xd/xdgcpp/package.nix | 27 +++++++++++++++++++++++++++
 1 file changed, 27 insertions(+)
 create mode 100644 pkgs/by-name/xd/xdgcpp/package.nix

diff --git a/pkgs/by-name/xd/xdgcpp/package.nix b/pkgs/by-name/xd/xdgcpp/package.nix
new file mode 100644
index 000000000000..ef8162e9fa15
--- /dev/null
+++ b/pkgs/by-name/xd/xdgcpp/package.nix
@@ -0,0 +1,27 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitHub,
+  cmake,
+}:
+
+stdenv.mkDerivation {
+  pname = "xdgcpp";
+  version = "0-unstable-2024-05-26";
+
+  src = fetchFromGitHub {
+    owner = "Grumbel";
+    repo = "xdgcpp";
+    rev = "e2c40c081e2ee2d315d1d0b3ae5981d5fd77260e";
+    sha256 = "sha256-eujYRUw8UpDFgEvjHUPsJ/QJN+A+hzcebfgteM9kvXM=";
+  };
+
+  nativeBuildInputs = [ cmake ];
+
+  meta = {
+    description = "Implementation of the XDG Base Directory Specification in C++";
+    maintainers = [ lib.maintainers.SchweGELBin ];
+    platforms = lib.platforms.linux;
+    license = lib.licenses.lgpl3;
+  };
+}
