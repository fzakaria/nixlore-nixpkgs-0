From: "Hythera" <87016780+Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] libcerf: modernize
Date: Thu, 19 Mar 2026 19:52:40 +0000
Message-ID: <501402.patch.88fcfc493631@nixpkgs.nixlore.dev>
In-Reply-To: <501402@nixpkgs.nixlore.dev>
References: <501402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501402/commits/88fcfc49363178b0b1ddcdc007a7f2f329d371bd
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libcerf/package.nix | 21 ++++++++++++++-------
 1 file changed, 14 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/li/libcerf/package.nix b/pkgs/by-name/li/libcerf/package.nix
index 76a4426a7b49..f7abcacf24ef 100644
--- a/pkgs/by-name/li/libcerf/package.nix
+++ b/pkgs/by-name/li/libcerf/package.nix
@@ -1,19 +1,23 @@
 {
   stdenv,
   lib,
-  fetchurl,
   cmake,
-  perl,
+  fetchFromGitLab,
   gnuplot,
+  nix-update-script,
+  perl,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libcerf";
   version = "3.2";
 
-  src = fetchurl {
-    url = "https://jugit.fz-juelich.de/mlz/libcerf/-/archive/v${finalAttrs.version}/libcerf-v${finalAttrs.version}.tar.gz";
-    sha256 = "sha256-6o0RDXPsJKZDBCyjlARhzLsbZUHiExDstwq05NwUSu8=";
+  src = fetchFromGitLab {
+    domain = "jugit.fz-juelich.de";
+    owner = "mlz";
+    repo = "libcerf";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-Q79E9YsmYFRZI21vi62d8tWA/+AU3YJMaY1CgdTLQGc=";
   };
 
   nativeBuildInputs = [
@@ -21,8 +25,11 @@ stdenv.mkDerivation (finalAttrs: {
     perl
   ];
 
-  passthru.tests = {
-    inherit gnuplot;
+  passthru = {
+    tests = {
+      inherit gnuplot;
+    };
+    updateScript = nix-update-script { };
   };
 
   meta = {
