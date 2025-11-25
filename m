From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pax-utils: enable seccomp and fuzzong only on `linux`
Date: Tue, 25 Nov 2025 06:31:31 +0000
Message-ID: <464821.patch.6a33ab8b96f0@nixpkgs.nixlore.dev>
In-Reply-To: <464821@nixpkgs.nixlore.dev>
References: <464821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464821/commits/6a33ab8b96f052670051ffe87ffa1257bbaf58d4
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On `darwin` the build fails on missing `memfd_create()` symbols as
https://hydra.nixos.org/build/314413362:

    ../fuzz-ar.c:18:7: error: call to undeclared function 'memfd_create'; ISO C99 and later do not support implicit function declarations [-Wimplicit-function-declaration]
       18 |         fd = memfd_create("fuzz-input.a", MFD_CLOEXEC);
          |              ^
---
 pkgs/by-name/pa/pax-utils/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/pa/pax-utils/package.nix b/pkgs/by-name/pa/pax-utils/package.nix
index 735039521fcc..b7bb2dc83645 100644
--- a/pkgs/by-name/pa/pax-utils/package.nix
+++ b/pkgs/by-name/pa/pax-utils/package.nix
@@ -5,7 +5,9 @@
   buildPackages,
   docbook_xml_dtd_44,
   docbook_xsl,
+  withFuzzing ? stdenv.hostPlatform.isLinux,
   withLibcap ? stdenv.hostPlatform.isLinux,
+  withSeccomp ? stdenv.hostPlatform.isLinux,
   libcap,
   pkg-config,
   meson,
@@ -29,7 +31,9 @@ stdenv.mkDerivation rec {
   strictDeps = true;
 
   mesonFlags = [
+    (lib.mesonBool "use_fuzzing" withFuzzing)
     (lib.mesonEnable "use_libcap" withLibcap)
+    (lib.mesonBool "use_seccomp" withSeccomp)
   ];
 
   depsBuildBuild = [ buildPackages.stdenv.cc ];
