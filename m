From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/8] hdf5-external-filter-plugins: init at 0.1.0-unstable-2022-11-11
Date: Tue, 24 Nov 2026 11:41:55 +0000
Message-ID: <592532.patch.01ece3f57c58@nixpkgs.nixlore.dev>
In-Reply-To: <592532@nixpkgs.nixlore.dev>
References: <592532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592532/commits/01ece3f57c585eb69193288cfb0c14378c38a73b
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../hdf5-external-filter-plugins/package.nix  | 73 +++++++++++++++++++
 1 file changed, 73 insertions(+)
 create mode 100644 pkgs/by-name/hd/hdf5-external-filter-plugins/package.nix

diff --git a/pkgs/by-name/hd/hdf5-external-filter-plugins/package.nix b/pkgs/by-name/hd/hdf5-external-filter-plugins/package.nix
new file mode 100644
index 000000000000..23e8f13a4ede
--- /dev/null
+++ b/pkgs/by-name/hd/hdf5-external-filter-plugins/package.nix
@@ -0,0 +1,73 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  fetchpatch,
+  cmake,
+  hdf5,
+  lz4,
+  bzip2,
+  unstableGitUpdater,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "hdf5-external-filter-plugins";
+  version = "0.1.0-unstable-2022-11-11";
+
+  src = fetchFromGitHub {
+    owner = "nexusformat";
+    repo = "HDF5-External-Filter-Plugins";
+    rev = "49e3b65eca772bca77af13ba047d8b577673afba";
+    hash = "sha256-bEzfWdZuHmb0PDzCqy8Dey4tLtq+4coO0sT0GzqrTYI=";
+  };
+
+  patches = [
+    (fetchpatch {
+      url = "https://github.com/spanezz/HDF5-External-Filter-Plugins/commit/6b337fe36da97a3ef72354393687ce3386c0709d.patch";
+      hash = "sha256-wnBEdL/MjEyRHPwaVtuhzY+DW1AFeaUQUmIXh+JaRHo=";
+    })
+  ];
+
+  postPatch = ''
+    substituteInPlace CMakeLists.txt \
+      --replace-fail "cmake_minimum_required(VERSION 3.0.0)" \
+        "cmake_minimum_required(VERSION 3.10)"
+  '';
+
+  nativeBuildInputs = [ cmake ];
+  buildInputs = [
+    hdf5
+    lz4
+    bzip2
+  ];
+
+  cmakeFlags = [
+    "-DENABLE_BITSHUFFLE_PLUGIN=yes"
+    "-DENABLE_LZ4_PLUGIN=yes"
+    "-DENABLE_BZIP2_PLUGIN=yes"
+  ];
+
+  doCheck = true;
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  passthru.updateScript = unstableGitUpdater {
+    tagPrefix = "v";
+  };
+
+  meta = {
+    description = "Dynamically loadable (compression) filters for HDF5";
+    homepage = "https://github.com/nexusformat/HDF5-External-Filter-Plugins";
+    license =
+      with lib.licenses;
+      AND [
+        (mkLicense {
+          shortName = "hdf5-plugins";
+          url = "https://github.com/nexusformat/HDF5-External-Filter-Plugins/blob/master/BZIP2/COPYING";
+        })
+        mit
+      ];
+    maintainers = with lib.maintainers; [ pmiddend ];
+    platforms = lib.platforms.unix;
+  };
+})
