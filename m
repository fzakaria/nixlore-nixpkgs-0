From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libsoup_3: 3.6.6 -> 3.7.1
Date: Mon, 13 Jul 2026 19:18:20 +0000
Message-ID: <541570.patch.3aa16a02faed@nixpkgs.nixlore.dev>
In-Reply-To: <541570@nixpkgs.nixlore.dev>
References: <541570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541570/commits/3aa16a02faedcd8a30d5537dd0e1f90570494cb3
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes varios security issues:
- CVE-2026-0719
- CVE-2026-0716 (previous fix was incomplete)
- CVE-2026-6324
- CVE-2026-5119
- CVE-2026-4271
- CVE-2026-1536
- CVE-2026-2708
- CVE-2026-2369

Upstream does not make it exactly obvious which commit fixes what CVE, and
does not publish a full list of CVEs in the release notes. Above list was
manually created by going through recent CVEs and reading associated fix MRs.
---
 pkgs/development/libraries/libsoup/3.x.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/libsoup/3.x.nix b/pkgs/development/libraries/libsoup/3.x.nix
index 81a11f4cc0da..0e2a49e6b8fb 100644
--- a/pkgs/development/libraries/libsoup/3.x.nix
+++ b/pkgs/development/libraries/libsoup/3.x.nix
@@ -7,6 +7,7 @@
   ninja,
   pkg-config,
   gnome,
+  zstd,
   libsysprof-capture,
   sqlite,
   buildPackages,
@@ -24,7 +25,7 @@
 
 stdenv.mkDerivation rec {
   pname = "libsoup";
-  version = "3.6.6";
+  version = "3.7.1";
 
   outputs = [
     "out"
@@ -34,7 +35,7 @@ stdenv.mkDerivation rec {
 
   src = fetchurl {
     url = "mirror://gnome/sources/${pname}/${lib.versions.majorMinor version}/${pname}-${version}.tar.xz";
-    hash = "sha256-Ue0K4G+dWkD0Af9Fni5fZS+aUQt3MOE1nuZtFNSHJ0A=";
+    hash = "sha256-nJbhG7kWQf4hlIATSZynFjk8npM2Vi+f+EnEHU7auA4=";
   };
 
   depsBuildBuild = [
@@ -60,6 +61,7 @@ stdenv.mkDerivation rec {
     glib.out
     brotli
     libnghttp2
+    zstd
   ]
   ++ lib.optionals stdenv.hostPlatform.isLinux [
     libsysprof-capture
