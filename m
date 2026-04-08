From: "Markus Kowalewski" <markus.kowalewski@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qdng: init at 1.0.0
Date: Wed, 08 Apr 2026 20:09:37 +0000
Message-ID: <508055.patch.aa4224fabd41@nixpkgs.nixlore.dev>
In-Reply-To: <508055@nixpkgs.nixlore.dev>
References: <508055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508055/commits/aa4224fabd410924253c195ac3535f45237cc3cd
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qd/qdng/package.nix | 60 ++++++++++++++++++++++++++++++++
 1 file changed, 60 insertions(+)
 create mode 100644 pkgs/by-name/qd/qdng/package.nix

diff --git a/pkgs/by-name/qd/qdng/package.nix b/pkgs/by-name/qd/qdng/package.nix
new file mode 100644
index 000000000000..d2267a71e623
--- /dev/null
+++ b/pkgs/by-name/qd/qdng/package.nix
@@ -0,0 +1,60 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  autoreconfHook,
+  bison,
+  flex,
+  gfortran,
+  blas,
+  bzip2,
+  fftw,
+  lapack,
+  libxml2,
+  protobuf_21,
+  zlib,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "qdng";
+  version = "1.0.0";
+
+  src = fetchFromGitHub {
+    owner = "quantum-dynamics-ng";
+    repo = "QDng";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-T59Bb014KSUOOFTFjPOrWmbF6GqIqAIyrb3Xe5TwU88=";
+  };
+
+  configureFlags = [
+    "--enable-openmp"
+    "--disable-gccopt"
+  ];
+
+  enableParallelBuilding = true;
+
+  nativeBuildInputs = [
+    autoreconfHook
+    bison
+    flex
+    gfortran
+  ];
+
+  buildInputs = [
+    blas
+    bzip2
+    fftw
+    lapack
+    libxml2
+    protobuf_21
+    zlib
+  ];
+
+  meta = {
+    description = "Molecular wavepacket dynamics package";
+    homepage = "https://github.com/quantum-dynamics-ng/QDng";
+    platforms = lib.platforms.linux;
+    maintainers = [ lib.maintainers.markuskowa ];
+    license = lib.licenses.gpl3Only;
+  };
+})
