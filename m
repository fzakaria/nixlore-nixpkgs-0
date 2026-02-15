From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] acme-client: move to by-name/
Date: Sun, 15 Feb 2026 21:28:36 +0000
Message-ID: <490834.patch.33df49bde831@nixpkgs.nixlore.dev>
In-Reply-To: <490834@nixpkgs.nixlore.dev>
References: <490834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490834/commits/33df49bde831d01c8d0a0e5b6abe67f55e582508
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ac/acme-client/package.nix       | 40 +++++++++++++++++++
 pkgs/tools/networking/acme-client/default.nix | 40 -------------------
 pkgs/top-level/all-packages.nix               |  4 --
 3 files changed, 40 insertions(+), 44 deletions(-)
 create mode 100644 pkgs/by-name/ac/acme-client/package.nix
 delete mode 100644 pkgs/tools/networking/acme-client/default.nix

diff --git a/pkgs/by-name/ac/acme-client/package.nix b/pkgs/by-name/ac/acme-client/package.nix
new file mode 100644
index 000000000000..d08602b7d3f3
--- /dev/null
+++ b/pkgs/by-name/ac/acme-client/package.nix
@@ -0,0 +1,40 @@
+{
+  lib,
+  gccStdenv,
+  fetchurl,
+  libbsd,
+  libressl,
+  pkg-config,
+}:
+
+gccStdenv.mkDerivation (finalAttrs: {
+  pname = "acme-client";
+  version = "1.3.3";
+
+  src = fetchurl {
+    url = "https://data.wolfsden.cz/sources/acme-client-${finalAttrs.version}.tar.gz";
+    hash = "sha256-HJOk2vlDD7ADrLdf/eLEp+teu9XN0KrghEe6y4FIDoI=";
+  };
+
+  nativeBuildInputs = [
+    pkg-config
+  ];
+
+  buildInputs = [
+    libbsd
+    libressl
+  ];
+
+  makeFlags = [
+    "PREFIX=${placeholder "out"}"
+  ];
+
+  meta = {
+    description = "Secure ACME/Let's Encrypt client";
+    homepage = "https://git.wolfsden.cz/acme-client-portable";
+    platforms = lib.platforms.unix;
+    license = lib.licenses.isc;
+    maintainers = with lib.maintainers; [ pmahoney ];
+    mainProgram = "acme-client";
+  };
+})
diff --git a/pkgs/tools/networking/acme-client/default.nix b/pkgs/tools/networking/acme-client/default.nix
deleted file mode 100644
index 6523c9eb9ac6..000000000000
--- a/pkgs/tools/networking/acme-client/default.nix
+++ /dev/null
@@ -1,40 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  libbsd,
-  libressl,
-  pkg-config,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "acme-client";
-  version = "1.3.3";
-
-  src = fetchurl {
-    url = "https://data.wolfsden.cz/sources/acme-client-${version}.tar.gz";
-    hash = "sha256-HJOk2vlDD7ADrLdf/eLEp+teu9XN0KrghEe6y4FIDoI=";
-  };
-
-  nativeBuildInputs = [
-    pkg-config
-  ];
-
-  buildInputs = [
-    libbsd
-    libressl
-  ];
-
-  makeFlags = [
-    "PREFIX=${placeholder "out"}"
-  ];
-
-  meta = {
-    description = "Secure ACME/Let's Encrypt client";
-    homepage = "https://git.wolfsden.cz/acme-client-portable";
-    platforms = lib.platforms.unix;
-    license = lib.licenses.isc;
-    maintainers = with lib.maintainers; [ pmahoney ];
-    mainProgram = "acme-client";
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e012505a0156..5acfb1d9acda 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -972,10 +972,6 @@ with pkgs;
 
   opnplug = adlplug.override { type = "OPN"; };
 
-  acme-client = callPackage ../tools/networking/acme-client {
-    stdenv = gccStdenv;
-  };
-
   aflplusplus = callPackage ../tools/security/aflplusplus { wine = null; };
 
   libdislocator = callPackage ../tools/security/aflplusplus/libdislocator.nix { };
