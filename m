From: "David Guibert" <david.guibert@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] libnpupnp: init at 6.2.3
Date: Fri, 29 Aug 2025 10:16:51 +0000
Message-ID: <438210.patch.cee868ffe114@nixpkgs.nixlore.dev>
In-Reply-To: <438210@nixpkgs.nixlore.dev>
References: <438210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438210/commits/cee868ffe114d883b7d65f83318f098abc18c8de
X-GitHub-Login: dguibert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libnpupnp/package.nix | 66 +++++++++++++++++++++++++++
 1 file changed, 66 insertions(+)
 create mode 100644 pkgs/by-name/li/libnpupnp/package.nix

diff --git a/pkgs/by-name/li/libnpupnp/package.nix b/pkgs/by-name/li/libnpupnp/package.nix
new file mode 100644
index 000000000000..16536e580538
--- /dev/null
+++ b/pkgs/by-name/li/libnpupnp/package.nix
@@ -0,0 +1,66 @@
+{
+  fetchgit,
+  stdenv,
+  lib,
+  pkg-config,
+  meson,
+  cmake,
+  ninja,
+  curl,
+  expat,
+  libmicrohttpd,
+  nix-update-script,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "libnpupnp";
+  version = "6.2.3";
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  src = fetchgit {
+    url = "https://framagit.org/medoc92/npupnp.git";
+    rev = "libnpupnp-v${version}";
+    sha256 = "sha256-opgAImyJ2EdlNuM+v9NdgeekHtGOlTbz/FyJm0SWtWI=";
+  };
+
+  nativeBuildInputs = [
+    meson
+    cmake
+    ninja
+    pkg-config
+    expat
+  ];
+
+  buildInputs = [
+    curl
+    libmicrohttpd
+  ];
+
+  passthru = {
+    updateScript = nix-update-script {
+      attrPath = pname;
+    };
+  };
+
+  meta = {
+    description = "A C++ base UPnP library, derived from Portable UPnP, a.k.a libupnp";
+
+    longDescription = ''
+      npupnp (new pupnp or not pupnp ?) is an UPnP library derived from the
+      venerable pupnp (https://github.com/pupnp/pupnp), based on its 1.6.x
+      branch (around 1.6.25).
+
+      The Linux SDK for UPnP Devices (libupnp) provides developers
+      with an API and open source code for building control points,
+      devices, and bridges that are compliant with Version 1.0 of the
+      UPnP Device Architecture Specification.
+    '';
+
+    license = "BSD-style";
+
+    homepage = "https://framagit.org/medoc92/npupnp";
+    platforms = lib.platforms.unix;
+  };
+}
