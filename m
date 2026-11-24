From: =?utf-8?q?=C4=B0lkecan_Bozdo=C4=9Fan?= <ilkecan@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] suitesparse-lagraph: init at 1.2.2
Date: Tue, 24 Nov 2026 13:06:12 +0000
Message-ID: <592560.patch.95c23a7e652f@nixpkgs.nixlore.dev>
In-Reply-To: <592560@nixpkgs.nixlore.dev>
References: <592560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592560/commits/95c23a7e652fa8f110106ece3ae3f1cd03774fbc
X-GitHub-Login: ilkecan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

LAGraph is a library of graph algorithms built on GraphBLAS. So far it
was only available as part of suitesparse. Build it from the standalone
upstream repository against suitesparse-graphblas, the same way
GraphBLAS itself is packaged.
---
 .../su/suitesparse-lagraph/package.nix        | 54 +++++++++++++++++++
 1 file changed, 54 insertions(+)
 create mode 100644 pkgs/by-name/su/suitesparse-lagraph/package.nix

diff --git a/pkgs/by-name/su/suitesparse-lagraph/package.nix b/pkgs/by-name/su/suitesparse-lagraph/package.nix
new file mode 100644
index 000000000000..0ef380bbfcd1
--- /dev/null
+++ b/pkgs/by-name/su/suitesparse-lagraph/package.nix
@@ -0,0 +1,54 @@
+{
+  lib,
+  cmake,
+  fetchFromGitHub,
+  stdenv,
+  suitesparse-graphblas,
+  writableTmpDirAsHomeHook,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "suitesparse-lagraph";
+  version = "1.2.2";
+
+  src = fetchFromGitHub {
+    owner = "GraphBLAS";
+    repo = "LAGraph";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-nvV/fMqBBtp9S4gVqVWc958Ocb827OCu2uXxSiVTJUc=";
+  };
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  outputs = [
+    "out"
+    "dev"
+  ];
+
+  nativeBuildInputs = [
+    cmake
+  ];
+
+  propagatedBuildInputs = [
+    suitesparse-graphblas
+  ];
+
+  # The GraphBLAS JIT writes its cache to $HOME.
+  nativeCheckInputs = [
+    writableTmpDirAsHomeHook
+  ];
+
+  doCheck = true;
+  # Tests are flaky in parallel; upstream runs them serially.
+  enableParallelChecking = false;
+
+  meta = {
+    description = "Library of graph algorithms based on GraphBLAS";
+    homepage = "https://github.com/GraphBLAS/LAGraph";
+    changelog = "https://github.com/GraphBLAS/LAGraph/blob/${finalAttrs.src.tag}/ChangeLog";
+    license = lib.licenses.bsd2;
+    maintainers = with lib.maintainers; [ ilkecan ];
+    platforms = lib.platforms.unix;
+  };
+})
