From: "Rasmus Enevoldsen" <rasmus@enev.dk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/19] octavePackages.netcdf: 1.0.18 -> 1.0.19
Date: Mon, 02 Mar 2026 21:57:07 +0000
Message-ID: <495985.patch.47ff2cd0b201@nixpkgs.nixlore.dev>
In-Reply-To: <495985@nixpkgs.nixlore.dev>
References: <495985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495985/commits/47ff2cd0b2010aa9e54791e31ca7cb7a1facb653
X-GitHub-Login: WiredMic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/octave-modules/netcdf/default.nix | 13 ++++++++-----
 1 file changed, 8 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/octave-modules/netcdf/default.nix b/pkgs/development/octave-modules/netcdf/default.nix
index 3381380940d5..4e41446c3a67 100644
--- a/pkgs/development/octave-modules/netcdf/default.nix
+++ b/pkgs/development/octave-modules/netcdf/default.nix
@@ -1,17 +1,20 @@
 {
   buildOctavePackage,
   lib,
-  fetchurl,
+  fetchFromGitHub,
   netcdf,
+  nix-update-script,
 }:
 
 buildOctavePackage rec {
   pname = "netcdf";
-  version = "1.0.18";
+  version = "1.0.19";
 
-  src = fetchurl {
-    url = "mirror://sourceforge/octave/${pname}-${version}.tar.gz";
-    sha256 = "sha256-ydgcKFh4uWuSlr7zw+k1JFUSzGm9tiWmOHV1IWvlgwk=";
+  src = fetchFromGitHub {
+    owner = "gnu-octave";
+    repo = "octave-netcdf";
+    tag = "v${version}";
+    sha256 = "sha256-yt39bd6EBLj7mr6EYngPfPXEMusncc9tx5So1Cp1zkM=";
   };
 
   propagatedBuildInputs = [
