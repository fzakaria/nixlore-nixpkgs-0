From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 087/100] bitwarden-desktop: use the vendored dart from sass-embedded
Date: Tue, 24 Mar 2026 20:45:43 +0000
Message-ID: <503151.patch.bcbb01918f2e@nixpkgs.nixlore.dev>
In-Reply-To: <503151@nixpkgs.nixlore.dev>
References: <503151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503151/commits/bcbb01918f2e574f79129fe6cdf9f1dd0b51ed36
X-GitHub-Login: aduh95
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Other dart versions might not work, like when we upgraded dart from
3.9.3 to 3.10.4 and the build might even silently fail.

(cherry picked from commit cdfe58996753cb9137d772aedecdae0d2f68e815)
---
 pkgs/by-name/bi/bitwarden-desktop/package.nix | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/bi/bitwarden-desktop/package.nix b/pkgs/by-name/bi/bitwarden-desktop/package.nix
index e10dae63b11a..6c56b6cebffc 100644
--- a/pkgs/by-name/bi/bitwarden-desktop/package.nix
+++ b/pkgs/by-name/bi/bitwarden-desktop/package.nix
@@ -3,7 +3,7 @@
   buildNpmPackage,
   cargo,
   copyDesktopItems,
-  dart,
+  dart-sass,
   darwin,
   electron_37,
   fetchFromGitHub,
@@ -130,8 +130,13 @@ buildNpmPackage' rec {
       exit 1
     fi
 
+    # force our dart-sass executable
     substituteInPlace node_modules/sass-embedded/dist/lib/src/compiler-path.js \
-      --replace-fail "\''${compiler_module_1.compilerModule}/dart-sass/src/dart" "${lib.getExe' dart "dartaotruntime"}"
+      --replace-fail "dart-sass/src/sass.snapshot" "dart-sass/src/sass.snapshot.disabled"
+
+    for f in $(find node_modules/ -name sass -type f -executable); do
+      ln -sf ${lib.getExe dart-sass} $f
+    done
 
     pushd apps/desktop/desktop_native/napi
     npm run build
