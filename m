From: "Nicolas Benes" <nbenes.gh@xandea.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ccfits: init at 2.7
Date: Mon, 18 May 2026 07:38:49 +0000
Message-ID: <521473.patch.a103e1245235@nixpkgs.nixlore.dev>
In-Reply-To: <521473@nixpkgs.nixlore.dev>
References: <521473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521473/commits/a103e12452359cbeab4942591d2e09a43da9d9e5
X-GitHub-Login: panicgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cc/ccfits/package.nix | 42 ++++++++++++++++++++++++++++++
 1 file changed, 42 insertions(+)
 create mode 100644 pkgs/by-name/cc/ccfits/package.nix

diff --git a/pkgs/by-name/cc/ccfits/package.nix b/pkgs/by-name/cc/ccfits/package.nix
new file mode 100644
index 000000000000..14285b2b08f6
--- /dev/null
+++ b/pkgs/by-name/cc/ccfits/package.nix
@@ -0,0 +1,42 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  cfitsio,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "ccfits";
+  version = "2.7";
+
+  src = fetchurl {
+    url = "https://heasarc.gsfc.nasa.gov/FTP/software/fitsio/ccfits/v${finalAttrs.finalPackage.version}/CCfits-${finalAttrs.finalPackage.version}.tar.gz";
+    hash = "sha256-9jVG0v7sv3MswIqqqAoutTNK2jf7JTAYG3NjpdvesBo=";
+  };
+
+  __structuredAttrs = true;
+  strictDeps = true;
+  enableParallelBuilding = true;
+
+  buildInputs = [ cfitsio ];
+
+  # $out/bin/cookbook only needed for manual tests
+  postInstall = ''
+    rm -rf $out/bin/
+  '';
+
+  meta = {
+    homepage = "https://heasarc.gsfc.nasa.gov/docs/software/fitsio/ccfits/";
+    description = "An object oriented interface to the cfitsio library";
+    longDescription = ''
+      CCfits is an object oriented interface to the cfitsio library. It is
+      designed to make the capabilities of cfitsio available to programmers
+      working in C++. It is written in ANSI C++ and implemented using the C++
+      Standard Library with namespaces, exception handling, and member
+      template functions.
+    '';
+    license = lib.licenses.cfitsio;
+    platforms = lib.platforms.unix;
+    maintainers = with lib.maintainers; [ panicgh ];
+  };
+})
