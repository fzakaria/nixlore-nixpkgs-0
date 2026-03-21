From: "Marcin Serwin" <marcin@serwin.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] eden: move nx_tzdb recipe to a separate file
Date: Sat, 21 Mar 2026 14:26:35 +0000
Message-ID: <501957.patch.c328d27b517d@nixpkgs.nixlore.dev>
In-Reply-To: <501957@nixpkgs.nixlore.dev>
References: <501957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501957/commits/c328d27b517d871ff5e5c7a17fe44563d2159c48
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Marcin Serwin <marcin@serwin.dev>
---
 pkgs/by-name/ed/eden/nx_tzdb.nix | 54 ++++++++++++++++++++++++++++++++
 pkgs/by-name/ed/eden/package.nix | 39 ++---------------------
 2 files changed, 57 insertions(+), 36 deletions(-)
 create mode 100644 pkgs/by-name/ed/eden/nx_tzdb.nix

diff --git a/pkgs/by-name/ed/eden/nx_tzdb.nix b/pkgs/by-name/ed/eden/nx_tzdb.nix
new file mode 100644
index 000000000000..03dd774c7507
--- /dev/null
+++ b/pkgs/by-name/ed/eden/nx_tzdb.nix
@@ -0,0 +1,54 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitea,
+  cmake,
+  ninja,
+  tzdata,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "tzdb_to_nx";
+  version = "120226";
+
+  src = fetchFromGitea {
+    domain = "git.crueter.xyz";
+    owner = "misc";
+    repo = "tzdb_to_nx";
+    tag = finalAttrs.version;
+    hash = "sha256-egPu8UVbj73RQ0Z5JMTjd5HVdy47WTfkUMlQaS0wUTg=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    ninja
+  ];
+
+  cmakeFlags = [
+    (lib.cmakeFeature "TZDB2NX_ZONEINFO_DIR" "${tzdata}/share/zoneinfo")
+    (lib.cmakeFeature "TZDB2NX_VERSION" tzdata.version)
+  ];
+
+  ninjaFlags = [ "x80e" ];
+
+  installPhase = ''
+    runHook preInstall
+
+    cp -r src/tzdb/nx $out
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "RFC 8536 time zone data converted to the Nintendo Switch format";
+    homepage = "https://git.crueter.xyz/misc/tzdb_to_nx";
+    maintainers = with lib.maintainers; [ marcin-serwin ];
+    license = with lib.licenses; [
+      # Converter
+      mit
+
+      # Data
+      publicDomain
+    ];
+    platforms = lib.platforms.all;
+  };
+})
diff --git a/pkgs/by-name/ed/eden/package.nix b/pkgs/by-name/ed/eden/package.nix
index 03a9d3ed524e..f28f655a49ca 100644
--- a/pkgs/by-name/ed/eden/package.nix
+++ b/pkgs/by-name/ed/eden/package.nix
@@ -44,7 +44,8 @@
   xbyak,
   zlib,
   zstd,
-  tzdata,
+  writeScript,
+  callPackage,
 }:
 
 let
@@ -54,38 +55,7 @@ let
     hash = "sha256-OC22KdawYK9yKiffqc1rtgrBanVExYMi9jqhvkwMD6w=";
   };
 
-  nx_tzdb = stdenv.mkDerivation (finalAttrs: {
-    name = "tzdb_to_nx";
-    version = "120226";
-
-    src = fetchFromGitea {
-      domain = "git.crueter.xyz";
-      owner = "misc";
-      repo = "tzdb_to_nx";
-      tag = finalAttrs.version;
-      hash = "sha256-egPu8UVbj73RQ0Z5JMTjd5HVdy47WTfkUMlQaS0wUTg=";
-    };
-
-    nativeBuildInputs = [
-      cmake
-      ninja
-    ];
-
-    cmakeFlags = [
-      (lib.cmakeFeature "TZDB2NX_ZONEINFO_DIR" "${tzdata}/share/zoneinfo")
-      (lib.cmakeFeature "TZDB2NX_VERSION" tzdata.version)
-    ];
-
-    ninjaFlags = [ "x80e" ];
-
-    installPhase = ''
-      runHook preInstall
-
-      cp -r src/tzdb/nx $out
-
-      runHook postInstall
-    '';
-  });
+  nx_tzdb = callPackage ./nx_tzdb.nix { };
 in
 
 stdenv.mkDerivation (finalAttrs: {
@@ -233,9 +203,6 @@ stdenv.mkDerivation (finalAttrs: {
       cc-by-sa-30
       cc0
 
-      # Timezone data
-      publicDomain
-
       # Vendored/incorporated libs
       apsl20
       llvm-exception
