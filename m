From: "Daniel Fahey" <dpf@helmcontrol.ltd>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] terminusdb: fix baked-in sandbox paths in Prolog saved state
Date: Wed, 01 Jul 2026 14:02:15 +0000
Message-ID: <537440.patch.4e4b610d8805@nixpkgs.nixlore.dev>
In-Reply-To: <537440@nixpkgs.nixlore.dev>
References: <537440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537440/commits/4e4b610d880524f2489d112754bf2544bed0efa9
X-GitHub-Login: daniel-fahey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/te/terminusdb/package.nix | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/pkgs/by-name/te/terminusdb/package.nix b/pkgs/by-name/te/terminusdb/package.nix
index 4884cfc2208d..c7b05acd2b40 100644
--- a/pkgs/by-name/te/terminusdb/package.nix
+++ b/pkgs/by-name/te/terminusdb/package.nix
@@ -100,6 +100,12 @@ stdenv.mkDerivation (finalAttrs: {
     substituteInPlace $cargoDepsCopy/*/tikv-jemalloc-sys-*/build.rs \
       --replace-fail 'format!("{orig_makeflags} {makeflags}")' \
                      'format!("{makeflags} {orig_makeflags}")'
+
+    # Hardcode terminus_home to a Nix store path that will exist both
+    # at compile time (via the symlink in preBuild) and at runtime.
+    substituteInPlace src/load_paths.pl \
+      --replace-fail "top_level_directory(TopDir)," \
+                     "TopDir = '$out/share/terminusdb',"
   '';
 
   strictDeps = true;
@@ -151,6 +157,11 @@ stdenv.mkDerivation (finalAttrs: {
   preBuild = ''
     export TERMINUSDB_GIT_HASH=$(cat $src/COMMIT)
     export TERMINUSDB_JWT_ENABLED=true
+
+    # Point terminus_home at the build directory during compilation
+    # so the Rust dylib and Prolog sources are findable.
+    mkdir -p $out/share/terminusdb
+    ln --symbolic --force --no-target-directory $PWD/src $out/share/terminusdb/src
   '';
 
   # Required for Prolog initialisation
@@ -160,6 +171,10 @@ stdenv.mkDerivation (finalAttrs: {
     runHook preInstall
     installBin terminusdb
     installManPage $src/docs/terminusdb.1
+
+    # Replace with the Nix store source so schema files are findable
+    # at runtime (the build directory no longer exists).
+    ln --symbolic --force --no-target-directory $src/src $out/share/terminusdb/src
     runHook postInstall
   '';
 
