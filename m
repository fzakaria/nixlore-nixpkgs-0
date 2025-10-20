From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/15] xcbuild: move darwin stdenv conditional into package nix
Date: Mon, 20 Oct 2025 18:40:10 +0000
Message-ID: <453948.patch.622bbe65cf98@nixpkgs.nixlore.dev>
In-Reply-To: <453948@nixpkgs.nixlore.dev>
References: <453948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453948/commits/622bbe65cf98654ed29cb734a0960459da9ea6df
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xc/xcbuild/package.nix | 5 ++++-
 pkgs/top-level/all-packages.nix     | 6 ------
 2 files changed, 4 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/xc/xcbuild/package.nix b/pkgs/by-name/xc/xcbuild/package.nix
index e9daa2ee4b7f..f1718438c579 100644
--- a/pkgs/by-name/xc/xcbuild/package.nix
+++ b/pkgs/by-name/xc/xcbuild/package.nix
@@ -16,7 +16,7 @@
   xcodeVer ? null,
   sdkVer ? null,
   productBuildVer ? null,
-}:
+}@args:
 
 # TODO(@reckenrode) enable this warning after uses in nixpkgs have been fixed
 #let
@@ -42,6 +42,9 @@
 #'' true;
 
 let
+  # xcbuild is included in the SDK. Avoid an infinite recursion by using a bootstrap stdenv.
+  stdenv = if args.stdenv.hostPlatform.isDarwin then darwin.bootstrapStdenv else args.stdenv;
+
   googletest = fetchFromGitHub {
     owner = "google";
     repo = "googletest";
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a53870485ac1..f635ebf928b5 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6763,12 +6763,6 @@ with pkgs;
 
   watson-ruby = callPackage ../development/tools/misc/watson-ruby { };
 
-  xcbuild = callPackage ../by-name/xc/xcbuild/package.nix {
-    stdenv =
-      # xcbuild is included in the SDK. Avoid an infinite recursion by using a bootstrap stdenv.
-      if stdenv.hostPlatform.isDarwin then darwin.bootstrapStdenv else stdenv;
-  };
-
   xcbuildHook = makeSetupHook {
     name = "xcbuild-hook";
     propagatedBuildInputs = [ xcbuild ];
