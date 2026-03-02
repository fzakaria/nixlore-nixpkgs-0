From: "Rasmus Enevoldsen" <rasmus@enev.dk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/19] octavePackages.quaternion: 2.4.1 -> 2.4.2
Date: Mon, 02 Mar 2026 21:57:08 +0000
Message-ID: <495985.patch.1439e24031ce@nixpkgs.nixlore.dev>
In-Reply-To: <495985@nixpkgs.nixlore.dev>
References: <495985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495985/commits/1439e24031ce6f4dbda0bcb9a9d5196aac7d2998
X-GitHub-Login: WiredMic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../octave-modules/quaternion/default.nix            | 12 ++----------
 1 file changed, 2 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/octave-modules/quaternion/default.nix b/pkgs/development/octave-modules/quaternion/default.nix
index 91e572da06d7..0fe0f7a33464 100644
--- a/pkgs/development/octave-modules/quaternion/default.nix
+++ b/pkgs/development/octave-modules/quaternion/default.nix
@@ -6,21 +6,13 @@
 
 buildOctavePackage rec {
   pname = "quaternion";
-  version = "2.4.1";
+  version = "2.4.2";
 
   src = fetchurl {
     url = "mirror://sourceforge/octave/${pname}-${version}.tar.gz";
-    sha256 = "sha256-kY5mU7dJuUjprub+LTc1BH6YGdEnP9ydX0lRU0fmOYE=";
+    sha256 = "sha256-S8tkdDlyaT8E7W0v6kkGs4qTU/G4DG5vLQvA9vjPOgc=";
   };
 
-  # Octave replaced many of the is_thing_type check function with isthing.
-  # The patch changes the occurrences of the old functions.
-  patchPhase = ''
-    sed -i s/is_numeric_type/isnumeric/g src/*.cc
-    sed -i s/is_real_type/isreal/g src/*.cc
-    sed -i s/is_bool_type/islogical/g src/*.cc
-  '';
-
   meta = {
     homepage = "https://gnu-octave.github.io/packages/quaternion/";
     license = lib.licenses.gpl3Plus;
