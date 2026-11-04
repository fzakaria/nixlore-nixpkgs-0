From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rubberband: propagate required deps
Date: Wed, 04 Nov 2026 18:01:29 +0000
Message-ID: <583263.patch.ea27045b7645@nixpkgs.nixlore.dev>
In-Reply-To: <583263@nixpkgs.nixlore.dev>
References: <583263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583263/commits/ea27045b76450fac77a04a562696ce94abed2a79
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ru/rubberband/package.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ru/rubberband/package.nix b/pkgs/by-name/ru/rubberband/package.nix
index 914d67991640..37d0efb578b7 100644
--- a/pkgs/by-name/ru/rubberband/package.nix
+++ b/pkgs/by-name/ru/rubberband/package.nix
@@ -43,14 +43,17 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   buildInputs = [
-    libsamplerate
     libsndfile
-    fftw
     vamp-plugin-sdk
     ladspa-header
     lv2
   ];
 
+  propagatedBuildInputs = [
+    libsamplerate
+    fftw
+  ];
+
   checkInputs = [
     boost
   ];
