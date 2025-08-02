From: "eymeric" <eymericdechelette@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ustreamer: add withPython option
Date: Sat, 02 Aug 2025 20:36:52 +0000
Message-ID: <430471.patch.edd83ee480ce@nixpkgs.nixlore.dev>
In-Reply-To: <430471@nixpkgs.nixlore.dev>
References: <430471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430471/commits/edd83ee480cea031e9eebf41411054291ab9a650
X-GitHub-Login: hatch01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/us/ustreamer/package.nix | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/pkgs/by-name/us/ustreamer/package.nix b/pkgs/by-name/us/ustreamer/package.nix
index 10aa23247573..92cbbbcef2cc 100644
--- a/pkgs/by-name/us/ustreamer/package.nix
+++ b/pkgs/by-name/us/ustreamer/package.nix
@@ -16,8 +16,10 @@
   nixosTests,
   systemdLibs,
   which,
+  python3Packages,
   withSystemd ? true,
   withJanus ? true,
+  withPython ? true,
 }:
 stdenv.mkDerivation rec {
   pname = "ustreamer";
@@ -36,6 +38,15 @@ stdenv.mkDerivation rec {
     libjpeg
     libdrm
   ]
+  ++ lib.optionals withPython (
+    with python3Packages;
+    [
+      python
+      setuptools
+      build
+      pip
+    ]
+  )
   ++ lib.optionals withSystemd [
     systemdLibs
   ]
@@ -57,6 +68,9 @@ stdenv.mkDerivation rec {
     "PREFIX=${placeholder "out"}"
     "WITH_V4P=1"
   ]
+  ++ lib.optionals withPython [
+    "WITH_PYTHON=1"
+  ]
   ++ lib.optionals withSystemd [
     "WITH_SYSTEMD=1"
   ]
