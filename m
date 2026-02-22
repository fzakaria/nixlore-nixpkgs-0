From: "Miguel Villa Floran" <miguel.villafloran@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fastdds: init at 3.4.2
Date: Sun, 22 Feb 2026 04:29:55 +0000
Message-ID: <492936.patch.7615df863030@nixpkgs.nixlore.dev>
In-Reply-To: <492936@nixpkgs.nixlore.dev>
References: <492936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492936/commits/7615df86303081aa505e352e23fa34bc8a55c122
X-GitHub-Login: Kaweees
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fa/fastdds/package.nix | 63 +++++++++++++++++++++++++++++
 1 file changed, 63 insertions(+)
 create mode 100644 pkgs/by-name/fa/fastdds/package.nix

diff --git a/pkgs/by-name/fa/fastdds/package.nix b/pkgs/by-name/fa/fastdds/package.nix
new file mode 100644
index 000000000000..94d46e30e87d
--- /dev/null
+++ b/pkgs/by-name/fa/fastdds/package.nix
@@ -0,0 +1,63 @@
+{
+  lib,
+  stdenv,
+  cmake,
+  fetchFromGitHub,
+  openssl,
+  asio,
+  tinyxml-2,
+  openjdk11,
+  python3,
+  foonathan-memory,
+  fastcdr,
+  pkg-config,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "fastdds";
+  version = "3.4.2";
+
+  src = fetchFromGitHub {
+    owner = "eProsima";
+    repo = "Fast-DDS";
+    rev = "v${finalAttrs.version}";
+    fetchSubmodules = true;
+    hash = "sha256-NTdkGRbE4yVMMZ/PqLC2nZYD0uIcmo1tr+ieOBSijCM=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    openjdk11
+    pkg-config
+  ];
+
+  buildInputs = [
+    openssl
+    asio
+    tinyxml-2
+    foonathan-memory
+    fastcdr
+    python3
+  ];
+
+  cmakeFlags = [
+    "-DCMAKE_BUILD_TYPE=Release"
+    "-DBUILD_SHARED_LIBS=ON"
+    "-DSECURITY=ON"
+    "-DCOMPILE_EXAMPLES=OFF"
+    "-DCMAKE_PREFIX_PATH=${foonathan-memory}"
+  ];
+
+  meta = {
+    description = "C++ implementation of the DDS (Data Distribution Service) standard";
+    homepage = "https://github.com/eProsima/Fast-DDS";
+    license = lib.licenses.asl20;
+    longDescription = ''
+      eProsima Fast DDS is a C++ implementation of the DDS (Data Distribution Service) standard
+      of the OMG (Object Management Group). It implements the RTPS (Real Time Publish Subscribe)
+      protocol, which provides publisher-subscriber communications over unreliable transports
+      such as UDP, as defined and maintained by the Object Management Group (OMG) consortium.
+    '';
+    platforms = lib.platforms.linux;
+  };
+})
