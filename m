From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dotnetfx{35,40}: drop
Date: Tue, 27 Jan 2026 14:42:22 +0000
Message-ID: <484400.patch.698004eb84e5@nixpkgs.nixlore.dev>
In-Reply-To: <484400@nixpkgs.nixlore.dev>
References: <484400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484400/commits/698004eb84e5ae61db34da58dc03a258a6662fd6
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

referenced nowhere
and i mean just look at these files and their commit history
furthermore:
- .NET 4.0 was EOL in 2016
- .NET 3.5 is still supported, but the package was created in
  970ce3a878b288b311e7bb16728c88fed42dbd1b (2010) as part Sander van der
  Burg's "experimental Visual C# build function for brave people" and since
  never touched except treewide refactors. That experimental build function
  has also been removed in 45c64ab798d56e146c6702fb88b67f1bb27a18bf (2025).
---
 .../libraries/dotnetfx35/default.nix          | 24 -------------------
 .../libraries/dotnetfx40/default.nix          | 24 -------------------
 pkgs/top-level/aliases.nix                    |  2 ++
 pkgs/top-level/all-packages.nix               |  4 ----
 4 files changed, 2 insertions(+), 52 deletions(-)
 delete mode 100644 pkgs/development/libraries/dotnetfx35/default.nix
 delete mode 100644 pkgs/development/libraries/dotnetfx40/default.nix

diff --git a/pkgs/development/libraries/dotnetfx35/default.nix b/pkgs/development/libraries/dotnetfx35/default.nix
deleted file mode 100644
index 73e6fa003090..000000000000
--- a/pkgs/development/libraries/dotnetfx35/default.nix
+++ /dev/null
@@ -1,24 +0,0 @@
-{ stdenv }:
-
-let
-  windir = "/cygdrive/c/WINDOWS";
-in
-{
-  pkg = stdenv.mkDerivation rec {
-    pname = "dotnetfx";
-    version = "3.5";
-    src = "${windir}/Microsoft.NET/Framework/v${version}";
-    buildCommand = ''
-      mkdir -p $out/bin
-      ln -s $src/MSBuild.exe $out/bin
-    '';
-  };
-
-  assembly20Path = "/cygdrive/c/WINDOWS/Microsoft.NET/Framework/v2.0.50727";
-
-  wcfPath = "/cygdrive/c/WINDOWS/Microsoft.NET/Framework/v3.0/WINDOW~1";
-
-  referenceAssembly30Path = "/cygdrive/c/PROGRA~1/REFERE~1/Microsoft/Framework/v3.0";
-
-  referenceAssembly35Path = "/cygdrive/c/PROGRA~1/REFERE~1/Microsoft/Framework/v3.5";
-}
diff --git a/pkgs/development/libraries/dotnetfx40/default.nix b/pkgs/development/libraries/dotnetfx40/default.nix
deleted file mode 100644
index 7ca67f186ac8..000000000000
--- a/pkgs/development/libraries/dotnetfx40/default.nix
+++ /dev/null
@@ -1,24 +0,0 @@
-{ stdenv }:
-
-let
-  windir = "/cygdrive/c/WINDOWS";
-in
-{
-  pkg = stdenv.mkDerivation rec {
-    pname = "dotnetfx";
-    version = "4.0.30319";
-    src = "${windir}/Microsoft.NET/Framework/v${version}";
-    buildCommand = ''
-      mkdir -p $out/bin
-      ln -s $src/MSBuild.exe $out/bin
-    '';
-  };
-
-  assembly20Path = "/cygdrive/c/WINDOWS/Microsoft.NET/Framework/v2.0.50727";
-
-  wcfPath = "/cygdrive/c/WINDOWS/Microsoft.NET/Framework/v3.0/WINDOW~1";
-
-  referenceAssembly30Path = "/cygdrive/c/PROGRA~1/REFERE~1/Microsoft/Framework/v3.0";
-
-  referenceAssembly35Path = "/cygdrive/c/PROGRA~1/REFERE~1/Microsoft/Framework/v3.5";
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index d2686039707a..e0a0d8fb3b54 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -567,6 +567,8 @@ mapAliases {
   dolphin-emu-beta = throw "'dolphin-emu-beta' has been renamed to/replaced by 'dolphin-emu'"; # Converted to throw 2025-10-27
   dontRecurseIntoAttrs = warnAlias "dontRecurseIntoAttrs has been removed from pkgs, use `lib.dontRecurseIntoAttrs` instead" lib.dontRecurseIntoAttrs; # Added 2025-10-30
   dotnetenv = throw "'dotnetenv' has been removed because it was unmaintained in Nixpkgs"; # Added 2025-07-11
+  dotnetfx35 = throw "'dotnetfx35' has been removed because it was unmaintained in Nixpkgs"; # Added 2026-01-27
+  dotnetfx40 = throw "'dotnetfx40' has been removed because it was unmaintained in Nixpkgs"; # Added 2026-01-27
   dotty = throw "'dotty' has been renamed to/replaced by 'scala_3'"; # Converted to throw 2025-10-27
   dovecot_fts_xapian = throw "'dovecot_fts_xapian' has been removed because it was unmaintained in Nixpkgs. Consider using dovecot-fts-flatcurve instead"; # Added 2025-08-16
   dsd = throw "dsd has been removed, as it was broken and lack of upstream maintenance"; # Added 2025-08-25
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 787beb739e3a..5bfb8418d1b6 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2351,10 +2351,6 @@ with pkgs;
 
   diffutils = callPackage ../tools/text/diffutils { };
 
-  dotnetfx35 = callPackage ../development/libraries/dotnetfx35 { };
-
-  dotnetfx40 = callPackage ../development/libraries/dotnetfx40 { };
-
   drone = callPackage ../development/tools/continuous-integration/drone { };
   drone-oss = callPackage ../development/tools/continuous-integration/drone {
     enableUnfree = false;
