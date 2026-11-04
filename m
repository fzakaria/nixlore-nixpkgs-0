From: "Arnaud TANGUY" <arn.tanguy@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/27] basis-universal: init at 2.50.0
Date: Wed, 04 Nov 2026 13:26:54 +0000
Message-ID: <583190.patch.573d3bb6d736@nixpkgs.nixlore.dev>
In-Reply-To: <583190@nixpkgs.nixlore.dev>
References: <583190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583190/commits/573d3bb6d736c312b90e8fb7b465cf5432a12ac6
X-GitHub-Login: arntanguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ba/basis-universal/package.nix | 41 +++++++++++++++++++++
 1 file changed, 41 insertions(+)
 create mode 100644 pkgs/by-name/ba/basis-universal/package.nix

diff --git a/pkgs/by-name/ba/basis-universal/package.nix b/pkgs/by-name/ba/basis-universal/package.nix
new file mode 100644
index 000000000000..f842d771312a
--- /dev/null
+++ b/pkgs/by-name/ba/basis-universal/package.nix
@@ -0,0 +1,41 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitHub,
+  cmake,
+  fetchpatch,
+}:
+
+stdenv.mkDerivation {
+  pname = "basis-universal";
+  version = "2.50.0";
+
+  src = fetchFromGitHub {
+    owner = "BinomialLLC";
+    repo = "basis_universal";
+    tag = "v2_50";
+    hash = "sha256-/dqtHr5wELHjB7N/nWRP/UL2sImWUh9nQqzJEzcl0nk=";
+  };
+
+  nativeBuildInputs = [ cmake ];
+
+  cmakeFlags = [
+    "-DBASISU_EXAMPLES=OFF"
+  ];
+
+  patches = [
+    # basis_universal does not provide proper cmake install target, not a basisuConfig.cmake for downstream consumption
+    # This patch is from the unmerged https://github.com/BinomialLLC/basis_universal/pull/420 PR
+    (fetchpatch {
+      url = "https://github.com/BinomialLLC/basis_universal/commit/8c4c65b6ed079a3a012a895b10d044fd9452dea5.patch";
+      hash = "sha256-ksISAzxyEXnTs6/wVjLYX3C/rDctgxdNmGCNqPD8FQM="; # Replace with the patch hash (or use lib.fakeHash to let Nix find it)
+    })
+  ];
+
+  meta = with lib; {
+    description = "Basis Universal GPU Texture Codec";
+    homepage = "https://github.com/BinomialLLC/basis_universal";
+    license = licenses.asl20;
+    platforms = platforms.all;
+  };
+}
