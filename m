From: "coolcuber" <rpgeorg@clemson.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/10] frobby: init at 0.9.9
Date: Wed, 13 May 2026 19:07:56 +0000
Message-ID: <519886.patch.d8ead35c02c3@nixpkgs.nixlore.dev>
In-Reply-To: <519886@nixpkgs.nixlore.dev>
References: <519886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519886/commits/d8ead35c02c3183aeb2a19d3d723846afb482db9
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 1dba638e858f0330887e5b88c46f76ccfb0f1b5d)
---
 pkgs/by-name/fr/frobby/package.nix | 65 ++++++++++++++++++++++++++++++
 1 file changed, 65 insertions(+)
 create mode 100644 pkgs/by-name/fr/frobby/package.nix

diff --git a/pkgs/by-name/fr/frobby/package.nix b/pkgs/by-name/fr/frobby/package.nix
new file mode 100644
index 000000000000..83a5ab0e2d41
--- /dev/null
+++ b/pkgs/by-name/fr/frobby/package.nix
@@ -0,0 +1,65 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+
+  gmp,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "frobby";
+  version = "0.9.9";
+
+  src = fetchFromGitHub {
+    owner = "Macaulay2";
+    repo = "frobby";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-LndLfORnypLqFgNMPEJ8jc2Fa2xWWgYS9rZ7gGFbwwo=";
+  };
+
+  buildInputs = [
+    gmp
+  ];
+
+  __structuredAttrs = true;
+
+  strictDeps = true;
+
+  enableParallelBuilding = true;
+
+  makeFlags = [
+    "MODE=shared"
+    "PREFIX=${placeholder "out"}"
+  ];
+
+  buildFlags = [
+    "all"
+    "library"
+  ];
+
+  preCheck = ''
+    patchShebangs --build ./test
+  '';
+
+  checkTarget = "test";
+
+  doCheck = true;
+
+  meta = {
+    mainProgram = "frobby";
+    description = "Software system and project for computations with monomial ideals";
+    longDescription = ''
+      Current functionality includes Euler characteristic, Hilbert series,
+      maximal standard monomials, combinatorial optimization on monomial
+      ideals, primary decomposition, irreducible decomposition, Alexander dual,
+      associated primes, minimization and intersection of monomial ideals as
+      well as the computation of Frobenius problems (using 4ti2) with very
+      large numbers. Frobby is also able to translate between formats that can
+      be used with several different computer systems, such as Macaulay2,
+      Monos, 4ti2, CoCoA4 and Singular. Thus Frobby can be used with any of
+      those systems.
+    '';
+    homepage = "https://github.com/Macaulay2/frobby";
+    license = lib.licenses.gpl2Plus;
+    maintainers = with lib.maintainers; [ coolcuber ];
+  };
+})
