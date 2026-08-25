From: "jj" <jsjeges@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] emscripten: check -fwasm-exceptions in installCheckPhase
Date: Tue, 25 Aug 2026 12:14:19 +0000
Message-ID: <556385.patch.761831b2ef00@nixpkgs.nixlore.dev>
In-Reply-To: <556385@nixpkgs.nixlore.dev>
References: <556385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556385/commits/761831b2ef0021abd56c99ce7cc2b7d2c5d2de2b
X-GitHub-Login: jsjeges
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Compile and link a throw/catch program with -fwasm-exceptions. The
catch handler makes the compiler emit its unwind-helper reference, so
the link fails when the LLVM/emscripten pairing regresses the
_Unwind_CallPersonality mismatch. The check gates every build of the
package, so CI catches the regression.

Assisted-by: Claude Code (Claude Fable 5)
---
 .../development/compilers/emscripten/default.nix | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/pkgs/development/compilers/emscripten/default.nix b/pkgs/development/compilers/emscripten/default.nix
index 54636b0a0fbb..25dc6e1cc03b 100644
--- a/pkgs/development/compilers/emscripten/default.nix
+++ b/pkgs/development/compilers/emscripten/default.nix
@@ -69,6 +69,7 @@ stdenv.mkDerivation rec {
     (replaceVars ./0001-emulate-clang-sysroot-include-logic.patch {
       resourceDir = "${llvmEnv}/lib/clang/${lib.versions.major llvmPackages.llvm.version}/";
     })
+    # Remove this patch when llvmPackages reaches LLVM 23
     ./0002-libunwind-restore-Unwind_CallPersonality.patch
   ];
 
@@ -197,6 +198,21 @@ stdenv.mkDerivation rec {
         runHook postInstall
   '';
 
+  doInstallCheck = true;
+
+  # C++ exceptions with -fwasm-exceptions must compile and link
+  # see https://github.com/NixOS/nixpkgs/pull/556385
+  installCheckPhase = ''
+    runHook preInstallCheck
+
+    pushd $TMPDIR
+    echo 'int main() { try { throw 42; } catch (int) { return 0; } return 1; }' > throw.cpp
+    $out/bin/em++ -fwasm-exceptions throw.cpp -o throw.js
+    popd
+
+    runHook postInstallCheck
+  '';
+
   passthru = {
     # HACK: Make emscripten look more like a cc-wrapper to GHC
     # when building the javascript backend.
