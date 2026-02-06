From: "Abdullah Imad" <me@imad.nyc>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] gr-scopy: init at 1.0.0
Date: Fri, 06 Feb 2026 19:31:13 +0000
Message-ID: <487734.patch.075bb15b673b@nixpkgs.nixlore.dev>
In-Reply-To: <487734@nixpkgs.nixlore.dev>
References: <487734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487734/commits/075bb15b673b0a626891f04e4aed9fd1bba6f085
X-GitHub-Login: imadnyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gr/gr-scopy/package.nix | 63 ++++++++++++++++++++++++++++
 1 file changed, 63 insertions(+)
 create mode 100644 pkgs/by-name/gr/gr-scopy/package.nix

diff --git a/pkgs/by-name/gr/gr-scopy/package.nix b/pkgs/by-name/gr/gr-scopy/package.nix
new file mode 100644
index 000000000000..5419ce58b78a
--- /dev/null
+++ b/pkgs/by-name/gr/gr-scopy/package.nix
@@ -0,0 +1,63 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  pkg-config,
+  gnuradio-scopy,
+  volk,
+  boost,
+  spdlog,
+  fmt,
+  gmp,
+  mpfr,
+  python3,
+  bison,
+  flex,
+  nix-update-script,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "gr-scopy";
+  version = "1.0.0";
+
+  src = fetchFromGitHub {
+    owner = "analogdevicesinc";
+    repo = "gr-scopy";
+    tag = "v${version}";
+    hash = "sha256-8jR0jUsIJUVmS3T89MuqL9lyFWN36brmYz73Jja3Vwo=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+    python3
+    python3.pkgs.pybind11
+    bison
+    flex
+  ];
+
+  buildInputs = [
+    gnuradio-scopy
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
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Scopy IIO blocks for GNU Radio";
+    homepage = "https://github.com/analogdevicesinc/gr-scopy";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ imadnyc ];
+    platforms = lib.platforms.linux;
+  };
+}
