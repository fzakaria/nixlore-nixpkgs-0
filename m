From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pkgsStatic.apple-sdk: enable bootstrap to avoid circular dependency with meson
Date: Tue, 20 Jan 2026 10:13:37 +0000
Message-ID: <481907.patch.e67dcb4977a6@nixpkgs.nixlore.dev>
In-Reply-To: <481907@nixpkgs.nixlore.dev>
References: <481907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481907/commits/e67dcb4977a6299eae0cc06f866c099f88ed79f2
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-Authored-By: Claude Sonnet 4.5 <noreply@anthropic.com>
---
 pkgs/by-name/ap/apple-sdk/package.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ap/apple-sdk/package.nix b/pkgs/by-name/ap/apple-sdk/package.nix
index 2a0dabd97ae0..de99e2178f79 100644
--- a/pkgs/by-name/ap/apple-sdk/package.nix
+++ b/pkgs/by-name/ap/apple-sdk/package.nix
@@ -12,8 +12,12 @@ in
   darwinSdkMajorVersion ? lib.versions.major stdenv.hostPlatform.darwinSdkVersion,
 
   # Enabling bootstrap disables propagation. Defaults to `false` (meaning to propagate certain packages and `xcrun`)
-  # except in stage0 of the Darwin stdenv bootstrap.
-  enableBootstrap ? stdenv.name == "bootstrap-stage0-stdenv-darwin",
+  # except in stage0 of the Darwin stdenv bootstrap or when building static to avoid circular dependencies.
+  # For static builds, propagating libiconv creates this cycle:
+  #   apple-sdk-static → libiconv-static → mkAppleDerivation (adds meson to nativeBuildInputs)
+  #   → meson → python3.pkgs.buildPythonApplication → wrapPython → pkgsBuildTarget.makeWrapper
+  #   → targetPackages.runtimeShell → bash-static → stdenv-darwin-static → apple-sdk-static
+  enableBootstrap ? stdenv.name == "bootstrap-stage0-stdenv-darwin" || stdenv.hostPlatform.isStatic,
 
   # Required by various phases
   callPackage,
