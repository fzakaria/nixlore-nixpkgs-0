From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] octavePackages.buildOctavePackage: move OCTAVE_HISTFILE into env
Date: Mon, 23 Mar 2026 11:25:16 +0000
Message-ID: <502541.patch.ee82e39ea2aa@nixpkgs.nixlore.dev>
In-Reply-To: <502541@nixpkgs.nixlore.dev>
References: <502541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502541/commits/ee82e39ea2aa6e11f2fd086714023bff9063f58c
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/interpreters/octave/build-octave-package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/interpreters/octave/build-octave-package.nix b/pkgs/development/interpreters/octave/build-octave-package.nix
index ba60b3872902..58a998116a88 100644
--- a/pkgs/development/interpreters/octave/build-octave-package.nix
+++ b/pkgs/development/interpreters/octave/build-octave-package.nix
@@ -81,6 +81,7 @@ let
     "nativeBuildInputs"
     "nativeOctavePkgTestInputs"
     "passthru"
+    "env"
   ];
 in
 stdenv.mkDerivation (
@@ -96,7 +97,9 @@ stdenv.mkDerivation (
     # packages are installed into octave during the environment building phase.
     isOctavePackage = true;
 
-    OCTAVE_HISTFILE = "/dev/null";
+    env = attrs.env or { } // {
+      OCTAVE_HISTFILE = "/dev/null";
+    };
 
     inherit src;
 
