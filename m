From: "Rasmus Enevoldsen" <rasmus@enev.dk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] octavePackages.control: 3.6.1 -> 4.2.1
Date: Sat, 28 Feb 2026 22:30:43 +0000
Message-ID: <495334.patch.2c443cbed042@nixpkgs.nixlore.dev>
In-Reply-To: <495334@nixpkgs.nixlore.dev>
References: <495334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495334/commits/2c443cbed0420ebd61b27f70a07edf892b71a1bf
X-GitHub-Login: WiredMic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Added fetchSubmodules to let control fetch slicot-reference.
Added updateScript, so it gets updates more often.
---
 .../octave-modules/control/default.nix            | 15 ++++++++++++---
 1 file changed, 12 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/octave-modules/control/default.nix b/pkgs/development/octave-modules/control/default.nix
index 4ba5c2f90799..afc3976c2eef 100644
--- a/pkgs/development/octave-modules/control/default.nix
+++ b/pkgs/development/octave-modules/control/default.nix
@@ -6,17 +6,19 @@
   lapack,
   blas,
   autoreconfHook,
+  nix-update-script,
 }:
 
 buildOctavePackage rec {
   pname = "control";
-  version = "3.6.1";
+  version = "4.2.1";
 
   src = fetchFromGitHub {
     owner = "gnu-octave";
     repo = "pkg-control";
-    tag = "control-${version}";
-    sha256 = "sha256-7beEsdrne50NY4lGCotxGXwwWnMzUR2CKCc20OCjd0g=";
+    tag = "${pname}-${version}";
+    fetchSubmodules = true;
+    sha256 = "sha256-NOZi003brDQ5nVyP7w5n7hxhafbiBwMPErhhTQhn2bw=";
   };
 
   # Running autoreconfHook inside the src directory fixes a compile issue about
@@ -41,6 +43,13 @@ buildOctavePackage rec {
     blas
   ];
 
+  passthru.updateScript = nix-update-script {
+    extraArgs = [
+      "--version-regex"
+      "control-(.*)"
+    ];
+  };
+
   meta = {
     homepage = "https://gnu-octave.github.io/packages/control/";
     license = lib.licenses.gpl3Plus;
