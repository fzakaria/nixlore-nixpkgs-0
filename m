From: "fliiiix" <hi@l33t.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] igprof: 5.9.18 -> 6.0.0
Date: Thu, 23 Jul 2026 06:06:38 +0000
Message-ID: <544783.patch.93cc79ba2ea8@nixpkgs.nixlore.dev>
In-Reply-To: <544783@nixpkgs.nixlore.dev>
References: <544783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544783/commits/93cc79ba2ea875700c9b8bf718d4aae607f6d6c1
X-GitHub-Login: fliiiix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ig/igprof/package.nix | 16 ++++------------
 1 file changed, 4 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/ig/igprof/package.nix b/pkgs/by-name/ig/igprof/package.nix
index a0fc1c0a5e58..127d77148346 100644
--- a/pkgs/by-name/ig/igprof/package.nix
+++ b/pkgs/by-name/ig/igprof/package.nix
@@ -4,32 +4,25 @@
   fetchFromGitHub,
   libunwind,
   cmake,
-  pcre,
+  pcre2,
   gdb,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
-  version = "5.9.18";
+  version = "6.0.0";
   pname = "igprof";
 
   src = fetchFromGitHub {
     owner = "igprof";
     repo = "igprof";
     rev = "v${finalAttrs.version}";
-    sha256 = "sha256-UTrAaH8C79km78Z/7NxvQ6dnl4u4Ki80nORf4bsoSNw=";
+    hash = "sha256-RIDnilCoYlq0D9CBJKMX1zg1DBQ4RPcOlfGcZ2xosUo=";
   };
 
-  postPatch = ''
-    substituteInPlace src/igprof \
-      --replace-fail libigprof.so $out/lib/libigprof.so
-    substituteInPlace CMakeLists.txt \
-      --replace-fail "CMAKE_MINIMUM_REQUIRED(VERSION 2.6)" "CMAKE_MINIMUM_REQUIRED(VERSION 3.10)"
-  '';
-
   buildInputs = [
     libunwind
     gdb
-    pcre
+    pcre2
   ];
   nativeBuildInputs = [ cmake ];
 
@@ -41,7 +34,6 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   meta = {
-    broken = (stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isAarch64);
     description = "Ignominous Profiler";
 
     longDescription = ''
