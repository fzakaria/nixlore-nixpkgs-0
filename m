From: "Ian Mitchell" <mitchell.ian.2001@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] sc3-plugins: add compiler optimization flag
Date: Tue, 09 Jun 2026 16:40:56 +0000
Message-ID: <530004.patch.e250f86e32fa@nixpkgs.nixlore.dev>
In-Reply-To: <530004@nixpkgs.nixlore.dev>
References: <530004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530004/commits/e250f86e32fae409532bf278cffa21a990ac8acf
X-GitHub-Login: pretentiousUsername
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also fixed the formatting in the file for this commit, since I've
gotten a bit too used to PEP8 standards.
---
 .../interpreters/supercollider/plugins/sc3-plugins.nix         | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/interpreters/supercollider/plugins/sc3-plugins.nix b/pkgs/development/interpreters/supercollider/plugins/sc3-plugins.nix
index 67614996cef1..bdb264fc6d27 100644
--- a/pkgs/development/interpreters/supercollider/plugins/sc3-plugins.nix
+++ b/pkgs/development/interpreters/supercollider/plugins/sc3-plugins.nix
@@ -26,11 +26,12 @@ stdenv.mkDerivation rec {
   buildInputs = [
     supercollider
     fftw
-    fftwFloat  # builds without this will return an error message about no FFTW3F-INCLUDE-DIR
+    fftwFloat # builds without this will return an error message about no FFTW3F-INCLUDE-DIR
   ];
 
   cmakeFlags = [
     "-DSC_PATH=${supercollider}/include/SuperCollider"
+    "-DCMAKE_BUILD_TYPE=Release"
     "-DSUPERNOVA=ON"
   ];
 
