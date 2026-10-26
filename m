From: "Connor Baker" <ConnorBaker01@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cvc5: make the JDK conditional on javaBindings
Date: Mon, 26 Oct 2026 00:28:59 +0000
Message-ID: <579032.patch.8a4ceb0f1aaf@nixpkgs.nixlore.dev>
In-Reply-To: <579032@nixpkgs.nixlore.dev>
References: <579032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579032/commits/8a4ceb0f1aaf6f9f8927b2f3f0f41dbe4aff9c1b
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cvc5 uses a JDK only when its BUILD_BINDINGS_JAVA option is on, and that
option is off by default. The unconditional jdk input therefore added a
JDK to every cvc5 build without building any Java bindings. Without it,
the x86_64-linux build closure of cvc5 shrinks from 1728 to 894
derivations, and cvc5 itself no longer rebuilds when the JDK changes.

Add a javaBindings argument (default false). jdk stays an ordinary
argument: callPackage always supplies it, and it is only evaluated when
javaBindings is set. When it is set, jdk goes into nativeBuildInputs.
javac, jar and java run on the build platform, and the JDK's setup hook
exports JAVA_HOME, which CMake's FindJava uses as a search hint, so it
must name a JDK that the build machine can run. A JDK in buildInputs
would set JAVA_HOME as well, to a host JDK when cross-compiling.
libcvc5jni only includes the JNI headers and links no JDK library.

The bindings install in cvc5's own layout: the jar in share/java and
libcvc5jni in lib, next to the CMake export that refers to the jar by a
relative path.

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/cv/cvc5/package.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/cv/cvc5/package.nix b/pkgs/by-name/cv/cvc5/package.nix
index 5004a64f731b..8c3ad6b6c444 100644
--- a/pkgs/by-name/cv/cvc5/package.nix
+++ b/pkgs/by-name/cv/cvc5/package.nix
@@ -14,6 +14,8 @@
   boost,
   jdk,
   libpoly,
+
+  javaBindings ? false,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -40,14 +42,14 @@ stdenv.mkDerivation (finalAttrs: {
         tomli
       ]
     ))
-  ];
+  ]
+  ++ lib.optionals javaBindings [ jdk ];
   buildInputs = [
     cadical'.dev
     symfpu
     gmp
     gtest
     boost
-    jdk
     libpoly
   ];
 
@@ -60,6 +62,7 @@ stdenv.mkDerivation (finalAttrs: {
   cmakeFlags = [
     "-DBUILD_SHARED_LIBS=1"
     "-DUSE_POLY=ON"
+    (lib.cmakeBool "BUILD_BINDINGS_JAVA" javaBindings)
   ];
 
   doCheck = true;
