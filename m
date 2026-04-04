From: "lukts30" <llukas21307@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] libguestfs: 1.56.2 -> 1.58.1
Date: Sat, 04 Apr 2026 07:29:30 +0000
Message-ID: <506530.patch.bc26bbc820a0@nixpkgs.nixlore.dev>
In-Reply-To: <506530@nixpkgs.nixlore.dev>
References: <506530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506530/commits/bc26bbc820a0fcc4a83facd818398f2034728cfa
X-GitHub-Login: lukts30
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add libselinux to buildInputs so SELinux support is enabled and guestfsd avoids duplicate do_setfiles/do_selinux_relabel linker symbols.
---
 pkgs/by-name/li/libguestfs/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libguestfs/package.nix b/pkgs/by-name/li/libguestfs/package.nix
index 3639c982d35f..159f701a8bf6 100644
--- a/pkgs/by-name/li/libguestfs/package.nix
+++ b/pkgs/by-name/li/libguestfs/package.nix
@@ -18,6 +18,7 @@
   acl,
   libcap,
   libcap_ng,
+  libselinux,
   libconfig,
   systemdLibs,
   fuse,
@@ -45,11 +46,11 @@ assert appliance == null || lib.isDerivation appliance;
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libguestfs";
-  version = "1.56.2";
+  version = "1.58.1";
 
   src = fetchurl {
     url = "https://libguestfs.org/download/${lib.versions.majorMinor finalAttrs.version}-stable/libguestfs-${finalAttrs.version}.tar.gz";
-    hash = "sha256-u0SJGnleC3khPO4sSRSVpt1ksh9ydEVZFzDX94kBaJo=";
+    hash = "sha256-G45bTvQ+hjAsPO3Lb7wBS+W8pehcoode8Xw89nxnEYA=";
   };
 
   strictDeps = true;
@@ -87,6 +88,7 @@ stdenv.mkDerivation (finalAttrs: {
     acl
     libcap
     libcap_ng
+    libselinux
     libconfig
     systemdLibs
     fuse
