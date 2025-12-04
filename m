From: "Gon Solo" <gonsolo@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] python3Packages.gdstk: init at 0.9.61
Date: Thu, 04 Dec 2025 18:57:28 +0000
Message-ID: <467894.patch.ff0f57888790@nixpkgs.nixlore.dev>
In-Reply-To: <467894@nixpkgs.nixlore.dev>
References: <467894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467894/commits/ff0f578887900698d983d5253bf71c583d785320
X-GitHub-Login: gonsolo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gd/gdstk/package.nix | 40 +++++++++++++++++++++++++++++++
 1 file changed, 40 insertions(+)
 create mode 100644 pkgs/by-name/gd/gdstk/package.nix

diff --git a/pkgs/by-name/gd/gdstk/package.nix b/pkgs/by-name/gd/gdstk/package.nix
new file mode 100644
index 000000000000..4a2c9645ab5e
--- /dev/null
+++ b/pkgs/by-name/gd/gdstk/package.nix
@@ -0,0 +1,40 @@
+{ lib, stdenv, fetchFromGitHub, cmake, zlib, qhull, python3Packages, ... }:
+
+# Since gdstk is primarily a Python package, we use the specific build function.
+with python3Packages;
+
+buildPythonPackage rec {
+  pname = "gdstk";
+  version = "0.9.61"; # Make sure this is the version you intend to package
+
+  format = "other";
+
+  src = fetchFromGitHub {
+    owner = "heitzmann";
+    repo = "gdstk";
+    rev = "v${version}";
+    # !! IMPORTANT !! 
+    # REPLACE THIS HASH. Nix will tell you the correct one if the build fails,
+    # or you can prefetch it.
+    hash = "sha256-soU+6EbyOkHGvVq230twiRzywOskhkkXFr5akBpvgBw="; 
+  };
+  
+  # Dependencies for the C++ library (which the Python module links against)
+  buildInputs = [ zlib qhull ];
+
+  # Build tools needed for the C++ parts (CMake)
+  nativeBuildInputs = [ cmake ];
+
+  # Dependencies required by the Python module at runtime
+  propagatedBuildInputs = [ numpy ]; 
+
+  # The meta attributes are crucial for Nixpkgs acceptance
+  meta = with lib; {
+    # Short, capitalized sentence, no trailing period.
+    description = "C++ library and Python module for creation and manipulation of GDSII and OASIS files"; 
+    homepage = "https://github.com/heitzmann/gdstk";
+    license = licenses.bsl11; # Boost Software License 1.0 (BSL-1.0)
+    # Add your maintainer handle (e.g., maintainers.gonsolo)
+    maintainers = with maintainers; [ ]; 
+  };
+}
