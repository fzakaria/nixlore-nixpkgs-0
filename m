From: "Nico Felbinger" <nico@felbinger.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gr-dect2: init at 0-unstable-2025-03-16
Date: Sat, 14 Mar 2026 16:32:10 +0000
Message-ID: <499864.patch.b9c2225ad4b2@nixpkgs.nixlore.dev>
In-Reply-To: <499864@nixpkgs.nixlore.dev>
References: <499864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499864/commits/b9c2225ad4b2859f7dfa7e5af83ca000062d73fd
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gr/gr-dect2/package.nix | 51 ++++++++++++++++++++++++++++
 1 file changed, 51 insertions(+)
 create mode 100644 pkgs/by-name/gr/gr-dect2/package.nix

diff --git a/pkgs/by-name/gr/gr-dect2/package.nix b/pkgs/by-name/gr/gr-dect2/package.nix
new file mode 100644
index 000000000000..0a450ec3a103
--- /dev/null
+++ b/pkgs/by-name/gr/gr-dect2/package.nix
@@ -0,0 +1,51 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  gnuradio,
+  spdlog,
+  mpir,
+  boost,
+  volk,
+  python3Packages,
+  gmpxx,
+}:
+
+stdenv.mkDerivation {
+  pname = "gr-dect2";
+  version = "0-unstable-2025-03-16";
+
+  src = fetchFromGitHub {
+    owner = "pavelyazev";
+    repo = "gr-dect2";
+    rev = "0d973fe433eebfe3eee6e7f2eeb1322f8976ab42";
+    hash = "sha256-zb22toxkVeAeMm3PHRS8crZ1PejjkAhvCFgz30kiPzo=";
+  };
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  nativeBuildInputs = [
+    cmake
+  ];
+
+  buildInputs = [
+    gnuradio
+    spdlog
+    mpir
+    boost
+    volk
+    python3Packages.pybind11
+    gmpxx
+    python3Packages.numpy
+  ];
+
+  meta = {
+    description = "Gnuradio module for real-time decoding of unencrypted DECT voice chnanels";
+    homepage = "https://github.com/pavelyazev/gr-dect2";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ felbinger ];
+    platforms = lib.platforms.linux;
+  };
+}
