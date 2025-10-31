From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/12] bazel_7: don't treat makeWrapper as a runtime shell utility
Date: Fri, 31 Oct 2025 18:53:32 +0000
Message-ID: <457326.patch.f552589cd4cb@nixpkgs.nixlore.dev>
In-Reply-To: <457326@nixpkgs.nixlore.dev>
References: <457326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457326/commits/f552589cd4cbb3fabdb13063dc355f06aac47022
X-GitHub-Login: boltzmannrain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

makeWrapper was listed in defaultShellUtils, so it ended up in the
main derivation's buildInputs, in the runtime inputs of the bash
wrapper, and in the PATH baked into bazel. As a buildInputs entry it
is a host-platform setup hook, which makes evaluation of e.g.
pkgsCross.aarch64-multiplatform.bazel_7 throw "makeWrapper/
makeShellWrapper must be in nativeBuildInputs".

The bootstrap binary was also wrapped with
`lib.makeBinPath nativeBuildInputs`, i.e. build-platform tools.

Drop makeWrapper from defaultShellUtils, list it explicitly where it is
used as a build tool, and give the bootstrap wrapper defaultShellPath.

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/ba/bazel_7/package.nix | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ba/bazel_7/package.nix b/pkgs/by-name/ba/bazel_7/package.nix
index bf956712f198..0f6a51a2dd92 100644
--- a/pkgs/by-name/ba/bazel_7/package.nix
+++ b/pkgs/by-name/ba/bazel_7/package.nix
@@ -99,11 +99,10 @@ let
       unzip
       which
       zip
-      makeWrapper
     ];
 
   # Bootstrap an existing Bazel so we can vendor deps with vendor mode
-  bazelBootstrap = stdenv.mkDerivation rec {
+  bazelBootstrap = stdenv.mkDerivation {
     name = "bazelBootstrap";
 
     src =
@@ -129,7 +128,7 @@ let
           hash = "sha256-4bRp4OvkRIvhpZ2r/eFJdwrByECHy3rncDEM1tClFYo=";
         };
 
-    nativeBuildInputs = defaultShellUtils;
+    nativeBuildInputs = [ makeWrapper ];
     buildInputs = [
       stdenv.cc.cc
     ];
@@ -159,7 +158,7 @@ let
       ''
       + ''
         wrapProgram $out/bin/bazel \
-          --prefix PATH : ${lib.makeBinPath nativeBuildInputs}
+          --prefix PATH : ${defaultShellPath}
       '';
 
     meta.sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
