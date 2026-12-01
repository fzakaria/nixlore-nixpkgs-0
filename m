From: "Naxdy" <naxdy@naxdy.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] libselinux: fix python build
Date: Tue, 01 Dec 2026 15:21:50 +0000
Message-ID: <596147.patch.0e9bc1fc8f0e@nixpkgs.nixlore.dev>
In-Reply-To: <596147@nixpkgs.nixlore.dev>
References: <596147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596147/commits/0e9bc1fc8f0eb427a51a97ae56c1615184ebabe0
X-GitHub-Login: Naxdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libselinux/package.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/by-name/li/libselinux/package.nix b/pkgs/by-name/li/libselinux/package.nix
index 9615d7a588d4..dde4a0a94ed5 100644
--- a/pkgs/by-name/li/libselinux/package.nix
+++ b/pkgs/by-name/li/libselinux/package.nix
@@ -1,6 +1,7 @@
 {
   lib,
   stdenv,
+  fetchpatch,
   fetchurl,
   pcre2,
   pkg-config,
@@ -33,6 +34,16 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-c9QZxuIOh0rapAGTcsvQl+7PTSduE/J+xeZ9NcC9IDw=";
   };
 
+  patches = [
+    # Python bindings build with SWIG 4.5.0
+    (fetchpatch {
+      name = "pyunicode.patch";
+      url = "https://github.com/SELinuxProject/selinux/commit/fb518ff492cd6a286f35b415cbd7fd0f6e3faedb.patch";
+      stripLen = 1;
+      hash = "sha256-Y/I7DZ6YXL+YvakVgXkOPJILNxBEn0coacwSQwFRFxY=";
+    })
+  ];
+
   nativeBuildInputs = [
     pkg-config
     python3
