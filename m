From: "Morgan Jones" <me@numin.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] kismet: 2023-07-R2 -> 2025-09-R1
Date: Sun, 26 Oct 2025 00:33:20 +0000
Message-ID: <455673.patch.1acaf6b89b35@nixpkgs.nixlore.dev>
In-Reply-To: <455673@nixpkgs.nixlore.dev>
References: <455673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455673/commits/1acaf6b89b3579e30061d9da1820d3cc4bc87665
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ki/kismet/package.nix | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ki/kismet/package.nix b/pkgs/by-name/ki/kismet/package.nix
index deba8d723e87..43677310ba31 100644
--- a/pkgs/by-name/ki/kismet/package.nix
+++ b/pkgs/by-name/ki/kismet/package.nix
@@ -6,6 +6,7 @@
   elfutils,
   fetchFromGitHub,
   glib,
+  libbtbb,
   libcap,
   libmicrohttpd,
   libnl,
@@ -13,6 +14,7 @@
   libusb1,
   libwebsockets,
   lm_sensors,
+  mosquitto,
   networkmanager,
   nix-update-script,
   nixosTests,
@@ -22,6 +24,7 @@
   protobuf,
   protobufc,
   python3,
+  rtl-sdr-librtlsdr,
   sqlite,
   withNetworkManager ? false,
   withPython ? stdenv.buildPlatform.canExecute stdenv.hostPlatform,
@@ -31,13 +34,13 @@
 
 stdenv.mkDerivation (finalPackage: {
   pname = "kismet";
-  version = "2023-07-R2";
+  version = "2025-09-R1";
 
   src = fetchFromGitHub {
     owner = "kismetwireless";
     repo = "kismet";
     tag = "kismet-${finalPackage.version}";
-    hash = "sha256-QwTjjZHnrlATFvHK9PLDTt76UjfZdzCmV6uXVgIMIYg=";
+    hash = "sha256-bwgeBIa5P1he0azWBu1YTXS9EGlHdJK8hS6A5Rj9XU4=";
   };
 
   postPatch = ''
@@ -76,6 +79,7 @@ stdenv.mkDerivation (finalPackage: {
   buildInputs = [
     binutils
     elfutils
+    libbtbb
     libcap
     libmicrohttpd
     libnl
@@ -83,9 +87,11 @@ stdenv.mkDerivation (finalPackage: {
     openssl
     libusb1
     libwebsockets
+    mosquitto
     pcre2
     protobuf
     protobufc
+    rtl-sdr-librtlsdr
     sqlite
     zlib
   ]
