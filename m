From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] countryguess: 0-unstable-2025-03-04 -> 0-unstable-2025-05-03
Date: Sat, 03 Oct 2026 16:19:12 +0000
Message-ID: <569885.patch.b0e0da10ad93@nixpkgs.nixlore.dev>
In-Reply-To: <569885@nixpkgs.nixlore.dev>
References: <569885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569885/commits/b0e0da10ad93698f85deffcfaab08b81e12f506c
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/countryguess/package.nix | 21 ++++++++++++++-------
 1 file changed, 14 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/co/countryguess/package.nix b/pkgs/by-name/co/countryguess/package.nix
index 1363ab91d30e..2e16f204d1ef 100644
--- a/pkgs/by-name/co/countryguess/package.nix
+++ b/pkgs/by-name/co/countryguess/package.nix
@@ -1,24 +1,27 @@
 {
   lib,
   python3Packages,
-  fetchFromGitHub,
+  fetchFromCodeberg,
   makeWrapper,
+  nix-update-script,
 }:
 
 python3Packages.buildPythonApplication {
   pname = "countryguess";
-  version = "0-unstable-2025-03-04";
+  version = "0-unstable-2025-05-03";
   # upstream pyproject.toml is nonsense. Copied from another project
   # without customizing it for this project.
   pyproject = false;
 
-  src = fetchFromGitHub {
-    owner = "swarbler";
+  src = fetchFromCodeberg {
+    owner = "sbird";
     repo = "countryguess";
-    rev = "28f45231bc3d8bedeb7d1b51d56ca1b56796ff8c";
-    hash = "sha256-S/fy94aRoVI2CvICrviQ2ZgVESWYLuREb5mwsfXL6Hc=";
+    rev = "36d840cbd27d3f0103f2786b7f64796965d23a9a";
+    hash = "sha256-OaCHrUvUKvdTNophi9qpGMzAIDcKfRJ9o5DkT1PrwDc=";
   };
 
+  __structuredAttrs = true;
+
   dependencies = with python3Packages; [
     art
     colorama
@@ -37,9 +40,13 @@ python3Packages.buildPythonApplication {
     runHook postInstall
   '';
 
+  passthru.updateScript = nix-update-script {
+    extraArgs = [ "--version=branch" ];
+  };
+
   meta = {
     description = "Guess the 193 U.N. recognised countries";
-    homepage = "https://github.com/swarbler/countryguess";
+    homepage = "https://codeberg.org/sbird/countryguess";
     license = lib.licenses.mit;
     platforms = lib.platforms.unix;
     maintainers = with lib.maintainers; [ ethancedwards8 ];
