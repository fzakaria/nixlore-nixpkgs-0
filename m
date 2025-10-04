From: "Rowenna Emma" <git@rowenna.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] buildGraalvm: remove unset vars
Date: Sat, 04 Oct 2025 00:56:17 +0000
Message-ID: <448389.patch.483a5e7a0e86@nixpkgs.nixlore.dev>
In-Reply-To: <448389@nixpkgs.nixlore.dev>
References: <448389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448389/commits/483a5e7a0e868e4fe43dcc95afb82085b93f586d
X-GitHub-Login: justrowingby
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This patch removes remaining uses of unset bash var $extraNativeImageArgs
which commit bc1bc1aa3 forgot to remove when deleting the var.
---
 .../compilers/graalvm/community-edition/buildGraalvm.nix      | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/compilers/graalvm/community-edition/buildGraalvm.nix b/pkgs/development/compilers/graalvm/community-edition/buildGraalvm.nix
index 7be63b3a0a5f..d1ef2e8470f1 100644
--- a/pkgs/development/compilers/graalvm/community-edition/buildGraalvm.nix
+++ b/pkgs/development/compilers/graalvm/community-edition/buildGraalvm.nix
@@ -224,7 +224,7 @@ let
           # -H:+StaticExecutableWithDynamicLibC is only available in Linux
           lib.optionalString (stdenv.hostPlatform.isLinux && !useMusl) ''
             echo "Ahead-Of-Time compilation with -H:+StaticExecutableWithDynamicLibC"
-            $out/bin/native-image -H:+UnlockExperimentalVMOptions -H:+StaticExecutableWithDynamicLibC -march=compatibility $extraNativeImageArgs HelloWorld
+            $out/bin/native-image -H:+UnlockExperimentalVMOptions -H:+StaticExecutableWithDynamicLibC -march=compatibility HelloWorld
             ./helloworld | fgrep 'Hello World'
           ''
         }
@@ -233,7 +233,7 @@ let
           # --static is only available in x86_64 Linux
           lib.optionalString (stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isx86_64 && useMusl) ''
             echo "Ahead-Of-Time compilation with --static and --libc=musl"
-            $out/bin/native-image $extraNativeImageArgs -march=compatibility --libc=musl --static HelloWorld
+            $out/bin/native-image -march=compatibility --libc=musl --static HelloWorld
             ./helloworld | fgrep 'Hello World'
           ''
         }
