From: "Mirza Arnaut" <mirza.arnaut45@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] csmapi: init at 3.1.0
Date: Sun, 04 Oct 2026 17:27:28 +0000
Message-ID: <570225.patch.3b448b858b0a@nixpkgs.nixlore.dev>
In-Reply-To: <570225@nixpkgs.nixlore.dev>
References: <570225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570225/commits/3b448b858b0a309dff61c5793f3c38b9966ad487
X-GitHub-Login: arunoruto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/cs/csmapi/package.nix | 65 ++++++++++++++++++++++++++++++
 pkgs/by-name/cs/csmapi/test.cpp    | 41 +++++++++++++++++++
 2 files changed, 106 insertions(+)
 create mode 100644 pkgs/by-name/cs/csmapi/package.nix
 create mode 100644 pkgs/by-name/cs/csmapi/test.cpp

diff --git a/pkgs/by-name/cs/csmapi/package.nix b/pkgs/by-name/cs/csmapi/package.nix
new file mode 100644
index 000000000000..a25121cbb107
--- /dev/null
+++ b/pkgs/by-name/cs/csmapi/package.nix
@@ -0,0 +1,65 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  fixDarwinDylibNames,
+  nix-update-script,
+  runCommandCC,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "csmapi";
+  version = "3.1.0";
+
+  src = fetchFromGitHub {
+    owner = "ngageoint";
+    repo = "csm";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-CVaCUvVvAgsYmhXcf0LXFq4vpuI067+MtTQZ9WyOewQ=";
+  };
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  nativeBuildInputs = lib.optionals stdenv.hostPlatform.isDarwin [ fixDarwinDylibNames ];
+
+  # Build with the generic Makefile and pass the flags the per-platform ones
+  # (Makefile.linux64, ...) would set: those force the pre-C++11 libstdc++
+  # ABI, and there is none for Darwin.
+  makeFlags = [
+    "CC=${stdenv.cc.targetPrefix}c++"
+    "COPTS=-fPIC -O2 -Wall -std=c++11"
+    "LDOPTS=-shared${lib.optionalString stdenv.hostPlatform.isElf " -Wl,-soname,libcsmapi.so.${lib.versions.major finalAttrs.version}"}"
+  ]
+  ++ lib.optional stdenv.hostPlatform.isDarwin "LIBRARY=libcsmapi.dylib";
+  installFlags = [ "INSTDIR=${placeholder "out"}" ];
+
+  # The install target always adds .so symlinks.
+  postInstall = lib.optionalString stdenv.hostPlatform.isDarwin ''
+    rm $out/lib/libcsmapi.so*
+  '';
+
+  passthru = {
+    tests.link = runCommandCC "csmapi-test" { buildInputs = [ finalAttrs.finalPackage ]; } ''
+      $CXX -std=c++11 ${./test.cpp} -lcsmapi -o test
+      ./test
+      touch $out
+    '';
+
+    updateScript = nix-update-script { };
+  };
+
+  meta = {
+    description = "Community Sensor Model (CSM) API for photogrammetric sensor models";
+    longDescription = ''
+      The Community Sensor Model API is a standard C++ interface between
+      sensor exploitation tools and sensor model plugins, used for both
+      terrestrial and planetary imagery.
+    '';
+    homepage = "https://github.com/ngageoint/csm";
+    changelog = "https://github.com/ngageoint/csm/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.unlicense;
+    maintainers = with lib.maintainers; [ arunoruto ];
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/by-name/cs/csmapi/test.cpp b/pkgs/by-name/cs/csmapi/test.cpp
new file mode 100644
index 000000000000..ea1ee859b1d6
--- /dev/null
+++ b/pkgs/by-name/cs/csmapi/test.cpp
@@ -0,0 +1,41 @@
+// Links against csmapi and exercises a few classes, including ones that are
+// easy to drop from a hand-written source list (the correlation functions).
+#include <cmath>
+#include <cstdio>
+
+#include <csm/DampedCosineCorrelationFunction.h>
+#include <csm/Ellipsoid.h>
+#include <csm/Plugin.h>
+#include <csm/Version.h>
+
+#define CHECK(cond)                                   \
+  do {                                                \
+    if (!(cond)) {                                    \
+      std::fprintf(stderr, "FAIL: %s\n", #cond);      \
+      return 1;                                       \
+    }                                                 \
+  } while (0)
+
+int main() {
+  csm::Version version = CURRENT_CSM_VERSION;
+  std::printf("CSM API %s\n", version.version().c_str());
+  CHECK(version.major() == 3);
+
+  // No plugins are loaded into a bare program.
+  CHECK(csm::Plugin::getList().empty());
+
+  // Default ellipsoid is WGS 84; a point 100 m above the equator.
+  csm::Ellipsoid wgs84;
+  CHECK(wgs84.getSemiMajorRadius() == CSM_WGS84_SEMI_MAJOR_AXIS);
+  double height = wgs84.calculateHeight(csm::EcefCoord(CSM_WGS84_SEMI_MAJOR_AXIS + 100.0, 0.0, 0.0));
+  std::printf("height: %.4f\n", height);
+  CHECK(std::fabs(height - 100.0) < 1e-3);
+
+  // A * exp(-dt/T) * cos(2*pi*dt/P) with A = 1, T = 10, P = 5.
+  csm::DampedCosineCorrelationFunction corr(1.0, 10.0, 5.0);
+  CHECK(corr.getCorrelationCoefficient(0.0) == 1.0);
+  CHECK(std::fabs(corr.getCorrelationCoefficient(5.0) - std::exp(-0.5)) < 1e-12);
+
+  std::puts("ok");
+  return 0;
+}
