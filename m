From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/15] atf: move darwin stdenv conditional into package.nix
Date: Mon, 20 Oct 2025 18:40:09 +0000
Message-ID: <453948.patch.f78015bfc095@nixpkgs.nixlore.dev>
In-Reply-To: <453948@nixpkgs.nixlore.dev>
References: <453948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453948/commits/f78015bfc09526c4882efe0ef1abc8ebcafb94c7
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/at/atf/package.nix | 8 +++++++-
 pkgs/top-level/all-packages.nix | 8 --------
 2 files changed, 7 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/at/atf/package.nix b/pkgs/by-name/at/atf/package.nix
index 8f0aa01360ae..712a1bf4e5da 100644
--- a/pkgs/by-name/at/atf/package.nix
+++ b/pkgs/by-name/at/atf/package.nix
@@ -6,7 +6,13 @@
   autoreconfHook,
   kyua,
   gitUpdater,
-}:
+  darwin,
+}@args:
+
+let
+  # atf is a dependency of libiconv. Avoid an infinite recursion with `pkgsStatic` by using a bootstrap stdenv.
+  stdenv = if args.stdenv.hostPlatform.isDarwin then darwin.bootstrapStdenv else args.stdenv;
+in
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "atf";
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index d54d71e478c3..a53870485ac1 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8681,14 +8681,6 @@ with pkgs;
       };
     } ../os-specific/darwin/darwin-min-version-hook/setup-hook.sh;
 
-  ### DEVELOPMENT / TESTING TOOLS
-
-  atf = callPackage ../by-name/at/atf/package.nix {
-    stdenv =
-      # atf is a dependency of libiconv. Avoid an infinite recursion with `pkgsStatic` by using a bootstrap stdenv.
-      if stdenv.hostPlatform.isDarwin then darwin.bootstrapStdenv else stdenv;
-  };
-
   ### DEVELOPMENT / LIBRARIES / AGDA
 
   agdaPackages = recurseIntoAttrs (
