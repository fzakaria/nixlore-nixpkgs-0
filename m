From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] openjdk: use the bootstrap JDK as the build JDK when cross compiling
Date: Wed, 04 Nov 2026 20:17:01 +0000
Message-ID: <583311.patch.50b807e3c0ff@nixpkgs.nixlore.dev>
In-Reply-To: <583311@nixpkgs.nixlore.dev>
References: <583311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583311/commits/50b807e3c0ffa2ba4173a08036add01f9a330b57
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/openjdk/generic.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/compilers/openjdk/generic.nix b/pkgs/development/compilers/openjdk/generic.nix
index 1861742de738..adb9b19ec4df 100644
--- a/pkgs/development/compilers/openjdk/generic.nix
+++ b/pkgs/development/compilers/openjdk/generic.nix
@@ -102,6 +102,8 @@ let
   atLeast23 = lib.versionAtLeast featureVersion "23";
   atLeast25 = lib.versionAtLeast featureVersion "25";
 
+  isCross = stdenv.hostPlatform != stdenv.buildPlatform;
+
   tagPrefix = if atLeast11 then "jdk-" else "jdk";
   version = lib.removePrefix "refs/tags/${tagPrefix}" source.src.rev;
   versionSplit = builtins.match (if atLeast11 then "(.+)+(.+)" else "(.+)-b(.+)") version;
@@ -329,6 +331,7 @@ stdenv.mkDerivation (finalAttrs: {
     "--with-zlib=system"
     "--with-giflib=system"
   ]
+  ++ lib.optional (atLeast11 && isCross) "--with-build-jdk=${jdk-bootstrap'.home}"
   ++ (
     if atLeast23 then
       [
