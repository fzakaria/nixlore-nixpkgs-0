From: "Ryan Omasta" <git@ryand.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] kicad-unstable{,-small}: 2026-10-07 -> 2026-11-03
Date: Fri, 30 Oct 2026 05:17:57 +0000
Message-ID: <580809.patch.cb43f1f221eb@nixpkgs.nixlore.dev>
In-Reply-To: <580809@nixpkgs.nixlore.dev>
References: <580809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580809/commits/cb43f1f221ebafed3c1d464022f367ad9ce94933
X-GitHub-Login: ryand56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://gitlab.com/kicad/code/kicad/-/compare/7aaaae9a362605adcbb727fc35adee2e3f6cfd4a...4e769b0965b984eb91f0372d047e116ecb35240b

Signed-off-by: Ryan Omasta <git@ryand.ca>
---
 pkgs/by-name/ki/kicad/base.nix                | 14 ++++++++++-
 .../runtime_stock_data_path-10.0.9.patch      | 25 +++++++++++++++++++
 pkgs/by-name/ki/kicad/versions.nix            | 20 +++++++--------
 3 files changed, 48 insertions(+), 11 deletions(-)
 create mode 100644 pkgs/by-name/ki/kicad/runtime_stock_data_path-10.0.9.patch

diff --git a/pkgs/by-name/ki/kicad/base.nix b/pkgs/by-name/ki/kicad/base.nix
index cfb1edbb0324..de4b1ae5ec27 100644
--- a/pkgs/by-name/ki/kicad/base.nix
+++ b/pkgs/by-name/ki/kicad/base.nix
@@ -30,6 +30,8 @@
   valgrind,
   protobuf_29,
   nng,
+  glslang,
+  sqlite,
 
   stable,
   testing,
@@ -66,8 +68,14 @@ stdenv.mkDerivation (finalAttrs: {
   patches = [
     # upstream issue 12941 (attempted to upstream, but appreciably unacceptable)
     ./writable.patch
+
     # https://gitlab.com/kicad/code/kicad/-/issues/15687
-    ./runtime_stock_data_path.patch
+    (
+      if (!stable && !testing) then
+        ./runtime_stock_data_path-10.0.9.patch
+      else
+        ./runtime_stock_data_path.patch
+    )
   ];
 
   # tagged releases don't have "unknown"
@@ -138,6 +146,10 @@ stdenv.mkDerivation (finalAttrs: {
     # This would otherwise cause a linking requirement for mbedtls.
     (nng.override { mbedtlsSupport = false; })
   ]
+  ++ optionals (!stable && !testing) [
+    glslang
+    sqlite
+  ]
   ++ optionals (stdenv.hostPlatform.isLinux) [
     libspnav
   ]
diff --git a/pkgs/by-name/ki/kicad/runtime_stock_data_path-10.0.9.patch b/pkgs/by-name/ki/kicad/runtime_stock_data_path-10.0.9.patch
new file mode 100644
index 000000000000..aede7e008764
--- /dev/null
+++ b/pkgs/by-name/ki/kicad/runtime_stock_data_path-10.0.9.patch
@@ -0,0 +1,25 @@
+diff --git a/common/paths.cpp b/common/paths.cpp
+--- a/common/paths.cpp
++++ b/common/paths.cpp
+@@ -151,6 +151,10 @@ wxString PATHS::GetStockDataPath( bool aRespectRunFromBuildDir )
+ {
+     wxString path;
+
++    if( wxGetEnv( wxT( "NIX_KICAD10_STOCK_DATA_PATH" ), &path ) ) {
++        return path;
++    }
++
+     if( aRespectRunFromBuildDir && RunningFromBuildDir() )
+     {
+         // Allow debugging from build dir by placing relevant files/folders in the build root
+@@ -198,6 +202,10 @@ wxString PATHS::GetStockEDALibraryPath()
+ {
+     wxString path;
+
++    if( wxGetEnv( wxT( "NIX_KICAD10_STOCK_DATA_PATH" ), &path ) ) {
++        return path;
++    }
++
+ #if defined( __WXMAC__ )
+     path = GetOSXKicadMachineDataDir();
+ #elif defined( __WXMSW__ )
diff --git a/pkgs/by-name/ki/kicad/versions.nix b/pkgs/by-name/ki/kicad/versions.nix
index 4acb1dd2c5cf..d407c5a7783f 100644
--- a/pkgs/by-name/ki/kicad/versions.nix
+++ b/pkgs/by-name/ki/kicad/versions.nix
@@ -47,23 +47,23 @@
   };
   "kicad-unstable" = {
     kicadVersion = {
-      version = "2026-10-07";
+      version = "2026-11-03";
       src = {
-        rev = "7aaaae9a362605adcbb727fc35adee2e3f6cfd4a";
-        sha256 = "1381kr0b16s2b5yphvx588a8y8wdczf1mi2m02d4anfjy0ybwnic";
+        rev = "4e769b0965b984eb91f0372d047e116ecb35240b";
+        sha256 = "1sxa3ay3vrfg0mz47l2mx3g29lphk3a7hvmzya7m60gbrp8dvjcj";
       };
     };
     libVersion = {
-      version = "2026-10-07";
+      version = "2026-11-03";
       libSources = {
-        symbols.rev = "e1bb0a65cb243525367c5dc7294665b9fd57fc4d";
-        symbols.sha256 = "056m402jkzz3pl5h2k48ywcqcrivvnhwrpc1rrxblcsmk1psfsxb";
+        symbols.rev = "45efbd93be87e365a21d743daf9b8a07e6414df6";
+        symbols.sha256 = "043jj2wadj5w9f0w9rh3fr2c36cf5alb4qyd16x8gr9h87v7grg1";
         templates.rev = "3ed4538b0f965d821df63a5fffc4441e723cfe7f";
         templates.sha256 = "0zs29zn8qjgxv0w1vyr8yxmj02m8752zagn4vcraqgik46dwg2id";
-        footprints.rev = "51f8a59ed7d5f3bab9bb296c7b767bb033f3ba4c";
-        footprints.sha256 = "06qc8nkgfd5301bzqqiqwg44g6pgjn0i9gp8j4585ay1vfd19ab4";
-        packages3d.rev = "8d4070daa0fa3f7a7f3c176f4ca7bffc4df392be";
-        packages3d.sha256 = "1q9jdrqcbxypy5zw50ganhkri71pq796ghxx3b10pin0300d1lwl";
+        footprints.rev = "a0dcd398e7ea4b00cdeb91efc35f09cceaa9097d";
+        footprints.sha256 = "17ibndq1ivy8h97n1fdx4xrg1s987ma10ihnvlz1bmzyssrisl4d";
+        packages3d.rev = "90ded0cc7deef2e2f1a9b42029cf7e5acc683a62";
+        packages3d.sha256 = "1wqdxwrmic8q99rdvwyjbnvi6ig9dq0qb81nx276qvpaw0b6z5if";
       };
     };
   };
