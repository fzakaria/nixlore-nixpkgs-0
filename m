From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rPackages.buildRPackage: don't depend on pname for stripping
Date: Tue, 06 Oct 2026 10:37:22 +0000
Message-ID: <570833.patch.c0a203c7c0a7@nixpkgs.nixlore.dev>
In-Reply-To: <570833@nixpkgs.nixlore.dev>
References: <570833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570833/commits/c0a203c7c0a7ebfccd259fbd113a49a0336b6a44
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/generic-builder.nix | 13 ++++++++-----
 1 file changed, 8 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/r-modules/generic-builder.nix b/pkgs/development/r-modules/generic-builder.nix
index e05b735d7901..ab3c2d1c7bea 100644
--- a/pkgs/development/r-modules/generic-builder.nix
+++ b/pkgs/development/r-modules/generic-builder.nix
@@ -102,11 +102,14 @@ stdenv.mkDerivation (
       runHook postInstall
     '';
 
-    stripDebugList = [
-      "library/${attrs.pname}/libs"
-      # Note: this is non-standard, but some packages do place binaries here via custom install logic (e.g. via install.libs.R)
-      "library/${attrs.pname}/bin"
-    ];
+    preFixup = ''
+      for path in "$out"/library/*; do
+        pkg_name="$(basename "$path")"
+        stripDebugList+=("library/$pkg_name/libs" "library/$pkg_name/bin")
+        # Note: the bin directory is non-standard, but some packages do place binaries there
+        # via custom install logic (e.g. via install.libs.R)
+      done
+    '';
 
     postFixup = ''
       if test -e $out/nix-support/propagated-build-inputs; then
