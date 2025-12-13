From: =?utf-8?q?Gunnar_=C3=9E=C3=B3r_Magn=C3=BAsson?= <gunnar@magnusson.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libnats-c: fix CMake _IMPORT_PREFIX
Date: Sat, 13 Dec 2025 01:43:22 +0000
Message-ID: <470320.patch.f2013de1238a@nixpkgs.nixlore.dev>
In-Reply-To: <470320@nixpkgs.nixlore.dev>
References: <470320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470320/commits/f2013de1238a830b3ba88010bc1ca5dbaa120d42
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The generated cnats-config.cmake file looks for include files under $out
but should look for them under $dev. Fix this in the same way as, for
example, in [1]. See [2] for other instances.

[1] https://github.com/NixOS/nixpkgs/pull/424658
[2] https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue%20_import_prefix

(cherry picked from commit 0eaeed139ab069e834291671fa57541adc9714d5)
---
 pkgs/by-name/li/libnats-c/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/li/libnats-c/package.nix b/pkgs/by-name/li/libnats-c/package.nix
index b071dd050ac5..4fc6f8938002 100644
--- a/pkgs/by-name/li/libnats-c/package.nix
+++ b/pkgs/by-name/li/libnats-c/package.nix
@@ -40,6 +40,11 @@ stdenv.mkDerivation rec {
       --replace '$'{prefix}/@CMAKE_INSTALL_LIBDIR@ @CMAKE_INSTALL_FULL_LIBDIR@
   '';
 
+  postFixup = ''
+    substituteInPlace $dev/lib/cmake/cnats/cnats-config.cmake \
+      --replace-fail "_IMPORT_PREFIX \"$out\"" "_IMPORT_PREFIX \"$dev\""
+  '';
+
   meta = {
     description = "C API for the NATS messaging system";
     homepage = "https://github.com/nats-io/nats.c";
