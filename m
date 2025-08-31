From: "Kiran Shila" <me@kiranshila.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] calceph: init at 4.0.5
Date: Sun, 31 Aug 2025 05:00:56 +0000
Message-ID: <438803.patch.aaf94dac7257@nixpkgs.nixlore.dev>
In-Reply-To: <438803@nixpkgs.nixlore.dev>
References: <438803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438803/commits/aaf94dac7257b0ba852ff9172934707a13922b14
X-GitHub-Login: activexray
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Angel J <78835633+Iamanaws@users.noreply.github.com>
---
 pkgs/by-name/ca/calceph/package.nix | 40 +++++++++++++++++++++++++++++
 1 file changed, 40 insertions(+)
 create mode 100644 pkgs/by-name/ca/calceph/package.nix

diff --git a/pkgs/by-name/ca/calceph/package.nix b/pkgs/by-name/ca/calceph/package.nix
new file mode 100644
index 000000000000..760ba2686f09
--- /dev/null
+++ b/pkgs/by-name/ca/calceph/package.nix
@@ -0,0 +1,40 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitLab,
+  cmake,
+  gfortran,
+}:
+stdenv.mkDerivation rec {
+  pname = "calceph";
+  version = "4.0.5";
+  src = fetchFromGitLab {
+    domain = "gitlab.obspm.fr";
+    owner = "imcce_calceph";
+    repo = "calceph";
+    tag = "calceph_${builtins.replaceStrings [ "." ] [ "_" ] version}";
+    hash = "sha256-V4Hh3FItBv3zYerNqNPeRJ5Afj3QTfdG3Ps5xeiDASg=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    gfortran
+  ];
+
+  cmakeFlags = [
+    (lib.cmakeBool "BUILD_SHARED_LIBS" (!stdenv.hostPlatform.isStatic))
+  ];
+
+  meta = {
+    homepage = "https://www.imcce.fr/inpop/calceph/";
+    changelog = "https://gitlab.obspm.fr/imcce_calceph/calceph/-/blob/${src.rev}/NEWS";
+    description = "C library for interacting with binary planetary ephemeris files, such INPOPxx, JPL DExxx and SPICE";
+    license = with lib.licenses; [
+      cecill21
+      cecill-b
+      cecill-c
+    ];
+    maintainers = with lib.maintainers; [ kiranshila ];
+    platforms = lib.platforms.all;
+  };
+}
