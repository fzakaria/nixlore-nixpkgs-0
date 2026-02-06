From: "Abdullah Imad" <me@imad.nyc>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] gr-m2k: init at 1.0.0
Date: Fri, 06 Feb 2026 19:31:14 +0000
Message-ID: <487734.patch.db3ae40bed61@nixpkgs.nixlore.dev>
In-Reply-To: <487734@nixpkgs.nixlore.dev>
References: <487734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487734/commits/db3ae40bed6103ae5c4d3aa55f051b891176cf2c
X-GitHub-Login: imadnyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gr/gr-m2k/package.nix | 64 ++++++++++++++++++++++++++++++
 1 file changed, 64 insertions(+)
 create mode 100644 pkgs/by-name/gr/gr-m2k/package.nix

diff --git a/pkgs/by-name/gr/gr-m2k/package.nix b/pkgs/by-name/gr/gr-m2k/package.nix
new file mode 100644
index 000000000000..7148688fcbde
--- /dev/null
+++ b/pkgs/by-name/gr/gr-m2k/package.nix
@@ -0,0 +1,64 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  pkg-config,
+  gnuradio-scopy,
+  gr-scopy,
+  libm2k,
+  volk,
+  boost,
+  spdlog,
+  fmt,
+  gmp,
+  mpfr,
+  python3,
+  nix-update-script,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "gr-m2k";
+  version = "1.0.0";
+
+  src = fetchFromGitHub {
+    owner = "analogdevicesinc";
+    repo = "gr-m2k";
+    tag = "v${version}";
+    hash = "sha256-1423dziEZHAnDA+pwNIEMD/hUpiecDg7v7ptvjqhSCA=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+    python3
+    python3.pkgs.pybind11
+  ];
+
+  buildInputs = [
+    gnuradio-scopy
+    gr-scopy
+    libm2k
+    volk
+    boost
+    spdlog
+    fmt
+    gmp
+    mpfr
+  ];
+
+  cmakeFlags = [
+    "-DENABLE_PYTHON=OFF"
+    "-DDIGITAL=OFF"
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "M2K-specific GNU Radio blocks";
+    homepage = "https://github.com/analogdevicesinc/gr-m2k";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ imadnyc ];
+    platforms = lib.platforms.linux;
+  };
+}
