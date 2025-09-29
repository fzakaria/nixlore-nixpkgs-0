From: "Sean Gilligan" <sean@msgilligan.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gradle: remove dependency on EOL jdk23, use jdk11 for test
Date: Mon, 29 Sep 2025 22:57:26 +0000
Message-ID: <447333.patch.4224c1dd5c77@nixpkgs.nixlore.dev>
In-Reply-To: <447333@nixpkgs.nixlore.dev>
References: <447333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447333/commits/4224c1dd5c7726a003446f35686d5c81b9c0e1bc
X-GitHub-Login: msgilligan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A passthru test of the javaToolchains configuration property was
using jdk23.

There is a requirement that the JDK version for the
test NOT be "the default for any of the gradle versions", so jdk11
is a good choice for the replacement since jdk17 and jdk21 are
currently used and jdk25 will be used in the future.
---
 pkgs/development/tools/build-managers/gradle/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/tools/build-managers/gradle/default.nix b/pkgs/development/tools/build-managers/gradle/default.nix
index a998bd5becc1..082b55c4c698 100644
--- a/pkgs/development/tools/build-managers/gradle/default.nix
+++ b/pkgs/development/tools/build-managers/gradle/default.nix
@@ -1,8 +1,8 @@
 {
   callPackage,
+  jdk11,
   jdk17,
   jdk21,
-  jdk23,
 }:
 
 let
@@ -56,7 +56,7 @@ let
           tests = {
             toolchains =
               let
-                javaVersion = lib.getVersion jdk23;
+                javaVersion = lib.getVersion jdk11;
                 javaMajorVersion = lib.versions.major javaVersion;
               in
               runCommand "detects-toolchains-from-nix-env"
@@ -65,7 +65,7 @@ let
                   nativeBuildInputs = [
                     (gradle.override {
                       javaToolchains = [
-                        jdk23
+                        jdk11
                       ];
                     })
                   ];
