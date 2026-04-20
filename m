From: "Jeffrey Benjamin Brown" <jeffbrown.the@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] libmonome: init at 1.4.9
Date: Mon, 20 Apr 2026 01:26:55 +0000
Message-ID: <511616.patch.11c0a29e6206@nixpkgs.nixlore.dev>
In-Reply-To: <511616@nixpkgs.nixlore.dev>
References: <511616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511616/commits/11c0a29e6206d7300cb3fa09b6cbc7fc9254c554
X-GitHub-Login: JeffreyBenjaminBrown
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

C library for interacting with monome devices (grids, arcs).

https://monome.org
https://github.com/monome/libmonome

ISC licensed. Upstream uses CMake and only requires libudev at
build/runtime on Linux.
---
 pkgs/by-name/li/libmonome/package.nix | 38 +++++++++++++++++++++++++++
 1 file changed, 38 insertions(+)
 create mode 100644 pkgs/by-name/li/libmonome/package.nix

diff --git a/pkgs/by-name/li/libmonome/package.nix b/pkgs/by-name/li/libmonome/package.nix
new file mode 100644
index 000000000000..4a21770d042a
--- /dev/null
+++ b/pkgs/by-name/li/libmonome/package.nix
@@ -0,0 +1,38 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  pkg-config,
+  udev,
+  nix-update-script,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "libmonome";
+  version = "1.4.9";
+
+  src = fetchFromGitHub {
+    owner = "monome";
+    repo = "libmonome";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-a5r8HrR2x8NdC8E1fz+4fuEk+2CGDTYcJdIVZfX9hCA=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+  ];
+
+  buildInputs = [ udev ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "C library for interacting with monome devices (grids, arcs)";
+    homepage = "https://github.com/monome/libmonome";
+    license = lib.licenses.isc;
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ ];
+  };
+})
