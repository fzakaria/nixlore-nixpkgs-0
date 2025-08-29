From: "David Guibert" <david.guibert@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] libupnp: init at 1.0.3
Date: Fri, 29 Aug 2025 10:16:52 +0000
Message-ID: <438210.patch.931797cb38ee@nixpkgs.nixlore.dev>
In-Reply-To: <438210@nixpkgs.nixlore.dev>
References: <438210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438210/commits/931797cb38ee361ee9144d5a5071f9a56053e8f7
X-GitHub-Login: dguibert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libupnpp/package.nix | 48 ++++++++++++++++++++++++++++
 1 file changed, 48 insertions(+)
 create mode 100644 pkgs/by-name/li/libupnpp/package.nix

diff --git a/pkgs/by-name/li/libupnpp/package.nix b/pkgs/by-name/li/libupnpp/package.nix
new file mode 100644
index 000000000000..15a04ddb2c68
--- /dev/null
+++ b/pkgs/by-name/li/libupnpp/package.nix
@@ -0,0 +1,48 @@
+{
+  fetchgit,
+  stdenv,
+  lib,
+  meson,
+  cmake,
+  ninja,
+  pkg-config,
+  libnpupnp,
+  curl,
+  expat,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "libupnpp";
+  version = "1.0.3";
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  src = fetchgit {
+    url = "https://framagit.org/medoc92/libupnpp.git";
+    rev = "libupnpp-v${version}";
+    sha256 = "sha256-duLmy9Vxh6/IAo/mZlX/VbqFQaXTpgN3nYFUMSn784E=";
+  };
+
+  nativeBuildInputs = [
+    meson
+    cmake
+    ninja
+    pkg-config
+  ];
+
+  buildInputs = [
+    libnpupnp
+    curl
+    expat
+  ];
+
+  meta = {
+    description = "higher level C++ API over libnpupnp or libupnp";
+
+    license = "BSD-style";
+
+    homepage = "https://framagit.org/medoc92/npupnp";
+    platforms = lib.platforms.unix;
+  };
+}
