From: "Nikolay Korotkiy" <sikmir@disroot.org>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_influxdb-cxx:_0.7.4_=E2=86=92_0.8.0?=
Date: Sat, 20 Dec 2025 17:36:59 +0000
Message-ID: <472763.patch.c680da94c24a@nixpkgs.nixlore.dev>
In-Reply-To: <472763@nixpkgs.nixlore.dev>
References: <472763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472763/commits/c680da94c24a52cf23fffa9cf30a0c5b3c85f343
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/in/influxdb-cxx/package.nix | 12 ++++--------
 1 file changed, 4 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/in/influxdb-cxx/package.nix b/pkgs/by-name/in/influxdb-cxx/package.nix
index 073934c53830..7454cc508a6f 100644
--- a/pkgs/by-name/in/influxdb-cxx/package.nix
+++ b/pkgs/by-name/in/influxdb-cxx/package.nix
@@ -5,30 +5,26 @@
   cmake,
   boost,
   catch2_3,
-  libcpr_1_10_5,
+  libcpr,
   trompeloeil,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "influxdb-cxx";
-  version = "0.7.4";
+  version = "0.8.0";
 
   src = fetchFromGitHub {
     owner = "offa";
     repo = "influxdb-cxx";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-i7YnFjAuhtMGZ26rEObbm+kPmtwzBB0fyMlJLyR+LLI=";
+    hash = "sha256-bP3Mfsv+20BfYiNdGFeNKHYdqGJSryrd7MWfqXjGnZw=";
   };
 
-  postPatch = ''
-    substituteInPlace CMakeLists.txt --replace-warn "-Werror" ""
-  '';
-
   nativeBuildInputs = [ cmake ];
 
   buildInputs = [
     boost
-    libcpr_1_10_5
+    libcpr
   ]
   ++ lib.optionals finalAttrs.finalPackage.doCheck [
     catch2_3
