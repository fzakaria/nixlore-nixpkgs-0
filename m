From: "Marcel" <me@m4rc3l.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] flaresolverr: 3.3.25 -> 3.4.1
Date: Tue, 30 Sep 2025 12:29:04 +0000
Message-ID: <447463.patch.8f23adc074c3@nixpkgs.nixlore.dev>
In-Reply-To: <447463@nixpkgs.nixlore.dev>
References: <447463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447463/commits/8f23adc074c363ea8aa873219253aa374e4b6940
X-GitHub-Login: MarcelCoding
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fl/flaresolverr/package.nix | 20 +++++++-------------
 1 file changed, 7 insertions(+), 13 deletions(-)

diff --git a/pkgs/by-name/fl/flaresolverr/package.nix b/pkgs/by-name/fl/flaresolverr/package.nix
index 030a84a9e190..3e7c92e96a45 100644
--- a/pkgs/by-name/fl/flaresolverr/package.nix
+++ b/pkgs/by-name/fl/flaresolverr/package.nix
@@ -17,38 +17,32 @@ let
   python = python3.withPackages (
     ps: with ps; [
       bottle
+      waitress
+      selenium
       func-timeout
       prometheus-client
-      selenium
-      waitress
-      xvfbwrapper
-
-      # For `undetected_chromedriver`
-      looseversion
       requests
+      certifi
       websockets
+      packaging
+      xvfbwrapper
     ]
   );
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "flaresolverr";
-  version = "3.3.25";
+  version = "3.4.1";
 
   src = fetchFromGitHub {
     owner = "FlareSolverr";
     repo = "FlareSolverr";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-AGRqJOIIePaJH0j0eyMFJ6Kddul3yXF6uw6dPMnskmY=";
+    hash = "sha256-ySYH4Ty6Z1mZWPIhIIX0+78RiozEHJ++3C4kBj7MfU0=";
   };
 
   nativeBuildInputs = [ makeWrapper ];
 
   postPatch = ''
-    substituteInPlace src/undetected_chromedriver/patcher.py \
-      --replace-fail \
-        "from distutils.version import LooseVersion" \
-        "from looseversion import LooseVersion"
-
     substituteInPlace src/utils.py \
       --replace-fail \
         'CHROME_EXE_PATH = None' \
