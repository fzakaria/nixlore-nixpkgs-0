From: "Rowenna Emma" <git@rowenna.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] buildGraalvm: refactor use of --add-flags
Date: Sat, 04 Oct 2025 00:56:18 +0000
Message-ID: <448389.patch.727a55225f60@nixpkgs.nixlore.dev>
In-Reply-To: <448389@nixpkgs.nixlore.dev>
References: <448389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448389/commits/727a55225f6018476bacdc4ae428329a3dbb7695
X-GitHub-Login: justrowingby
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Simplifies the flag-handling code by using only one --add-flags,
rather than treating --add-flags like --add-flag by mapping it onto every flag
---
 .../compilers/graalvm/community-edition/buildGraalvm.nix   | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/compilers/graalvm/community-edition/buildGraalvm.nix b/pkgs/development/compilers/graalvm/community-edition/buildGraalvm.nix
index d1ef2e8470f1..13c9ff105e91 100644
--- a/pkgs/development/compilers/graalvm/community-edition/buildGraalvm.nix
+++ b/pkgs/development/compilers/graalvm/community-edition/buildGraalvm.nix
@@ -137,8 +137,8 @@ let
 
       postInstall =
         let
-          cLibsAsFlags = (map (l: "--add-flags '-H:CLibraryPath=${l}/lib'") cLibs);
-          preservedNixVariables = [
+          cLibsFlags = (map (l: "-H:CLibraryPath=${l}/lib") cLibs);
+          preservedNixVarFlags = [
             "-ENIX_BINTOOLS"
             "-ENIX_BINTOOLS_WRAPPER_TARGET_HOST_${stdenv.cc.suffixSalt}"
             "-ENIX_BUILD_CORES"
@@ -161,7 +161,6 @@ let
             "-EMACOSX_DEPLOYMENT_TARGET_FOR_TARGET"
             "-ENIX_APPLE_SDK_VERSION"
           ];
-          preservedNixVariablesAsFlags = (map (f: "--add-flags '${f}'") preservedNixVariables);
         in
         ''
           # jni.h expects jni_md.h to be in the header search path.
@@ -182,7 +181,7 @@ let
 
           wrapProgram $out/bin/native-image \
             --prefix PATH : ${binPath} \
-            ${toString (cLibsAsFlags ++ preservedNixVariablesAsFlags)}
+            --add-flags "${toString (cLibsFlags ++ preservedNixVarFlags)}"
         '';
 
       preFixup = lib.optionalString (stdenv.hostPlatform.isLinux) ''
