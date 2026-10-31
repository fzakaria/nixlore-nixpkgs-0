From: "Markus Kowalewski" <markus.kowalewski@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/32] soapyairspy: 0.2.0 -> 0.2.1
Date: Sat, 31 Oct 2026 12:31:23 +0000
Message-ID: <581390.patch.72186959ce23@nixpkgs.nixlore.dev>
In-Reply-To: <581390@nixpkgs.nixlore.dev>
References: <581390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581390/commits/72186959ce23bf2452c11c343b3b8de05da7988b
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/so/soapyairspy/package.nix | 17 ++---------------
 1 file changed, 2 insertions(+), 15 deletions(-)

diff --git a/pkgs/by-name/so/soapyairspy/package.nix b/pkgs/by-name/so/soapyairspy/package.nix
index 30e73d8ff24e..4543272ed0ce 100644
--- a/pkgs/by-name/so/soapyairspy/package.nix
+++ b/pkgs/by-name/so/soapyairspy/package.nix
@@ -2,7 +2,6 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  fetchpatch,
   cmake,
   airspy,
   soapysdr,
@@ -10,27 +9,15 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "soapyairspy";
-  version = "0.2.0";
+  version = "0.2.1";
 
   src = fetchFromGitHub {
     owner = "pothosware";
     repo = "SoapyAirspy";
     tag = "soapy-airspy-${finalAttrs.version}";
-    hash = "0g23yybnmq0pg2m8m7dbhif8lw0hdsmnnjym93fdyxfk5iln7fsc";
+    hash = "sha256-Qc9IJ1Q0zBEphKoDhUiSU9DBndoRodo5hNjlP2eTkXo=";
   };
 
-  patches = [
-    (fetchpatch {
-      url = "https://github.com/pothosware/SoapyAirspy/commit/1be30c33b394fc4d2aeea4287e8df8701adad5a0.patch";
-      hash = "sha256-ZEIyyd2tOK1diPh8BsEqALHGgdVCV6tZP9xeQNeeXl8=";
-    })
-    # CMake < 3.5 compat fix. Remove after (https://github.com/pothosware/SoapyAirspy/pull/31 is merged && next version bump).
-    (fetchpatch {
-      url = "https://github.com/pothosware/SoapyAirspy/pull/31/commits/0ee4a5e8edff9f2bbea60dd069d2cc958e314a3e.patch";
-      hash = "sha256-TQs4rDw+kRmxnuUwhhq9ioCsbKKniwuspSk/c7wazMM=";
-    })
-  ];
-
   strictDeps = true;
   __structuredAttrs = true;
 
