From: "Muntasir Mahmud" <muntasir.joypurhat@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] thermald: 2.5.12 -> 2.5.13
Date: Sat, 17 Oct 2026 08:26:30 +0000
Message-ID: <575176.patch.48c6246a1927@nixpkgs.nixlore.dev>
In-Reply-To: <575176@nixpkgs.nixlore.dev>
References: <575176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575176/commits/48c6246a192795ea17514fed60bc36c075152e86
X-GitHub-Login: MuntasirSZN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/th/thermald/package.nix | 20 +++-----------------
 1 file changed, 3 insertions(+), 17 deletions(-)

diff --git a/pkgs/by-name/th/thermald/package.nix b/pkgs/by-name/th/thermald/package.nix
index 97c310a20de8..71f66cb10692 100644
--- a/pkgs/by-name/th/thermald/package.nix
+++ b/pkgs/by-name/th/thermald/package.nix
@@ -7,7 +7,6 @@
   docbook_xml_dtd_412,
   docbook-xsl-nons,
   fetchFromGitHub,
-  fetchpatch,
   gtk-doc,
   libevdev,
   libtool,
@@ -20,7 +19,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "thermald";
-  version = "2.5.12";
+  version = "2.5.13";
 
   outputs = [
     "out"
@@ -31,23 +30,9 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "intel";
     repo = "thermal_daemon";
     rev = "v${finalAttrs.version}";
-    sha256 = "sha256-pppza3HVKl27K/dM4G5h9095N9Fw4a/7FZD95/2Llu8=";
+    sha256 = "sha256-SFVQQzWOG8vdxiWV9lFnz9niVJB5QaclWGENzGgqZCk=";
   };
 
-  patches = [
-    # Fix "[ERR]Non mobile platform, exiting.." issue.
-    # https://github.com/intel/thermal_daemon/issues/589
-    # (Will be included in the next release).
-    #
-    # NOTES:
-    # - https://github.com/NixOS/nixos-hardware/issues/208
-    (fetchpatch {
-      name = "demote-fatal-error-to-warning-for-non-mobile-platform.patch";
-      url = "https://github.com/panchoh/thermal_daemon/commit/7f2a5d09010c1ffa9ce53c4fe0e673bcc504ea67.patch";
-      hash = "sha256-XQM6OfIg/2SZxhxB/NrCUEiWxBl/AtI4Y/jdcXBVoJM=";
-    })
-  ];
-
   nativeBuildInputs = [
     autoconf
     autoconf-archive
@@ -71,6 +56,7 @@ stdenv.mkDerivation (finalAttrs: {
     "--sysconfdir=${placeholder "out"}/etc"
     "--localstatedir=/var"
     "--enable-gtk-doc"
+    "--enable-doc"
     "--with-dbus-sys-dir=${placeholder "out"}/share/dbus-1/system.d"
     "--with-systemdsystemunitdir=${placeholder "out"}/etc/systemd/system"
   ];
