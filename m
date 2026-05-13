From: "coolcuber" <rpgeorg@clemson.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/10] mathic: init at 1.3
Date: Wed, 13 May 2026 19:07:57 +0000
Message-ID: <519886.patch.531c0bccf340@nixpkgs.nixlore.dev>
In-Reply-To: <519886@nixpkgs.nixlore.dev>
References: <519886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519886/commits/531c0bccf3409afd98357bb012672cb8e90a5cce
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 969b9869177e60e9a58117b2d0f8e95cee78f250)
---
 pkgs/by-name/ma/mathic/package.nix | 65 ++++++++++++++++++++++++++++++
 1 file changed, 65 insertions(+)
 create mode 100644 pkgs/by-name/ma/mathic/package.nix

diff --git a/pkgs/by-name/ma/mathic/package.nix b/pkgs/by-name/ma/mathic/package.nix
new file mode 100644
index 000000000000..0c479abd798d
--- /dev/null
+++ b/pkgs/by-name/ma/mathic/package.nix
@@ -0,0 +1,65 @@
+{
+  lib,
+  fetchFromGitHub,
+  stdenv,
+
+  autoreconfHook,
+  gtest,
+  memtailor,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "mathic";
+  version = "1.3";
+
+  src = fetchFromGitHub {
+    owner = "Macaulay2";
+    repo = "mathic";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-6xkNnn/8XugeBi91+9iTWHj8l5M6SH8tjsC8N2sLEnA=";
+  };
+
+  buildInputs = [
+    memtailor
+  ];
+
+  nativeBuildInputs = [
+    autoreconfHook
+  ];
+
+  checkInputs = [
+    gtest
+  ];
+
+  configureFlags = [
+    (lib.withFeature finalAttrs.doCheck "gtest")
+  ];
+
+  __structuredAttrs = true;
+
+  strictDeps = true;
+
+  enableParallelBuilding = true;
+
+  doCheck = true;
+
+  meta = {
+    description = "C++ library of fast data structures designed for use in Groebner basis computation";
+    longDescription = ''
+      Mathic is a C++ library of fast data structures designed for use in
+      Groebner basis computation. This includes data structures for ordering
+      S-pairs, performing divisor queries and ordering polynomial terms during
+      polynomial reduction.  With Mathic you get to use highly optimized code
+      with little effort so that you can focus more of your time on whatever
+      part of your Groebner basis implementation that you are interested in.
+      The data structures use templates to allow you to use them with whatever
+      representation of monomials/terms and coefficients that your code uses.
+      In fact the only places where Mathic defines its own monomials/terms is
+      in the test code and example code. Currently only dense representations
+      of terms/monomials are suitable since Mathic will frequently ask "what is
+      the exponent of variable number x in this term/monomial?".
+    '';
+    homepage = "https://github.com/Macaulay2/mathic";
+    license = lib.licenses.lgpl2Plus;
+    maintainers = with lib.maintainers; [ coolcuber ];
+  };
+})
