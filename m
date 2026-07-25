From: "as3ii" <as3ii777@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] espanso: 2.3.0 -> 2.4.0
Date: Sat, 25 Jul 2026 15:07:06 +0000
Message-ID: <545633.patch.4547e5925e7c@nixpkgs.nixlore.dev>
In-Reply-To: <545633@nixpkgs.nixlore.dev>
References: <545633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545633/commits/4547e5925e7c9180f33535c5191b2da010c9e1bf
X-GitHub-Login: as3ii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/es/espanso/package.nix | 15 +++------------
 1 file changed, 3 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/es/espanso/package.nix b/pkgs/by-name/es/espanso/package.nix
index 89a22162a0d5..0f0e7831e5dc 100644
--- a/pkgs/by-name/es/espanso/package.nix
+++ b/pkgs/by-name/es/espanso/package.nix
@@ -35,16 +35,16 @@ assert stdenv.hostPlatform.isDarwin -> !x11Support;
 assert stdenv.hostPlatform.isDarwin -> !waylandSupport;
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "espanso";
-  version = "2.3.0";
+  version = "2.4.0";
 
   src = fetchFromGitHub {
     owner = "espanso";
     repo = "espanso";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-WvFV+WZxwaGCfMVEbfHrQZS0LtgJElmOtSXK9jEeaDk=";
+    hash = "sha256-MCV4v0f7VXwS0ZrphURMb/sZqKR2pwPPCut6zOzWYIE=";
   };
 
-  cargoHash = "sha256-E3z8NfKZiQsaYqDKXSIltETa4cSL0ShHnUMymjH5pas=";
+  cargoHash = "sha256-JFXCsTV9DAIP5T3QouQ2bzSlVVa+LIgQBOE68Z7UVe4=";
 
   nativeBuildInputs = [
     kdePackages.extra-cmake-modules
@@ -90,15 +90,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
     xdotool
   ];
 
-  patches = [
-    # remove when version > 2.3.0
-    (fetchpatch {
-      name = "fix-welcome-screen-expansion.patch";
-      url = "https://github.com/espanso/espanso/commit/5d5fc84df695d628d1d9c3e7e3854c2991a64d64.patch";
-      hash = "sha256-dhoqq0V8b8mGvZvPInHiHKGmGDDFO/SH5HqMY7EA134=";
-    })
-  ];
-
   postPatch =
     lib.optionalString stdenv.hostPlatform.isDarwin ''
       substituteInPlace scripts/create_bundle.sh \
