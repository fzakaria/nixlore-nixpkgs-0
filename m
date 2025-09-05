From: "Robert James Hernandez" <rob@sarcasticadmin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] ax25-tools: move src to radiocatalog
Date: Fri, 05 Sep 2025 14:16:13 +0000
Message-ID: <440432.patch.da771f41a4ab@nixpkgs.nixlore.dev>
In-Reply-To: <440432@nixpkgs.nixlore.dev>
References: <440432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440432/commits/da771f41a4ab6c075c8265e56b3533d44bb63683
X-GitHub-Login: sarcasticadmin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

    Moving to a mirror of the src at radiocatalog on GitHub since
    https://linux-ax25.in-berlin.de is unreliable.
---
 pkgs/by-name/ax/ax25-tools/package.nix | 17 +++++++++++------
 1 file changed, 11 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/ax/ax25-tools/package.nix b/pkgs/by-name/ax/ax25-tools/package.nix
index dd209afa8cd5..9f2f4c2b845b 100644
--- a/pkgs/by-name/ax/ax25-tools/package.nix
+++ b/pkgs/by-name/ax/ax25-tools/package.nix
@@ -1,7 +1,8 @@
 {
   lib,
   stdenv,
-  fetchurl,
+  fetchFromGitHub,
+  autoreconfHook,
   libax25,
 }:
 
@@ -9,13 +10,17 @@ stdenv.mkDerivation rec {
   pname = "ax25-tools";
   version = "0.0.10-rc5";
 
+  nativeBuildInputs = [ autoreconfHook ];
+
   buildInputs = [ libax25 ];
 
-  # Due to recent unsolvable administrative domain problems with linux-ax25.org,
-  # the new domain is linux-ax25.in-berlin.de
-  src = fetchurl {
-    url = "https://linux-ax25.in-berlin.de/pub/ax25-tools/ax25-tools-${version}.tar.gz";
-    sha256 = "sha256-kqnLi1iobcufVWMPxUyaRsWKIPyTvtUkuMERGQs2qgY=";
+  # src from linux-ax25.in-berlin.de remote has been
+  # unreliable, pointing to github mirror from the radiocatalog
+  src = fetchFromGitHub {
+    owner = "radiocatalog";
+    repo = "ax25-tools";
+    tag = "ax25-tools-${finalAttrs.version}";
+    hash = "sha256-yoFflC3KU3cKQEENj4MF793TvUdf38C2Q9B7nMuLgMg=";
   };
 
   configureFlags = [
