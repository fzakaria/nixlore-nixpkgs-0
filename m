From: "drew-dirac" <drew@diracinc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] add cgal_5
Date: Fri, 22 Aug 2025 10:23:46 +0000
Message-ID: <435845.patch.5334a0c9eac0@nixpkgs.nixlore.dev>
In-Reply-To: <435845@nixpkgs.nixlore.dev>
References: <435845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435845/commits/5334a0c9eac0dd8230799d37d18799485e5452e5
X-GitHub-Login: Ylannl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cg/cgal/5.nix | 43 ++++++++++++++++++++++++++++++++++++++
 1 file changed, 43 insertions(+)
 create mode 100644 pkgs/by-name/cg/cgal/5.nix

diff --git a/pkgs/by-name/cg/cgal/5.nix b/pkgs/by-name/cg/cgal/5.nix
new file mode 100644
index 000000000000..3cd02b75cb92
--- /dev/null
+++ b/pkgs/by-name/cg/cgal/5.nix
@@ -0,0 +1,43 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  cmake,
+  boost,
+  gmp,
+  mpfr,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "cgal";
+  version = "5.6.2";
+
+  src = fetchurl {
+    url = "https://github.com/CGAL/cgal/releases/download/v${version}/CGAL-${version}.tar.xz";
+    hash = "sha256-RY9g346PHy/a2TyPJOGqj0sJXMYaFPrIG5BoDXMGpC4=";
+  };
+
+  # note: optional component libCGAL_ImageIO would need zlib and opengl;
+  #   there are also libCGAL_Qt{3,4} omitted ATM
+  buildInputs = [
+    boost
+    gmp
+    mpfr
+  ];
+  nativeBuildInputs = [ cmake ];
+
+  patches = [ ./cgal_path.patch ];
+
+  doCheck = false;
+
+  meta = with lib; {
+    description = "Computational Geometry Algorithms Library";
+    homepage = "http://cgal.org";
+    license = with licenses; [
+      gpl3Plus
+      lgpl3Plus
+    ];
+    platforms = platforms.all;
+    maintainers = [ maintainers.raskin ];
+  };
+}
\ No newline at end of file
