From: "FliegendeWurst" <arne.keller@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rebar3: enable __structuredAttrs + strictDeps, cleanup
Date: Fri, 10 Jul 2026 13:18:23 +0000
Message-ID: <540340.patch.b2df76a3ec45@nixpkgs.nixlore.dev>
In-Reply-To: <540340@nixpkgs.nixlore.dev>
References: <540340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540340/commits/b2df76a3ec458c4d4ded15ee9b9b0d7b4b83a9be
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/build-managers/rebar3/default.nix   | 42 ++++++++++++++-----
 1 file changed, 31 insertions(+), 11 deletions(-)

diff --git a/pkgs/development/tools/build-managers/rebar3/default.nix b/pkgs/development/tools/build-managers/rebar3/default.nix
index 653aa1a8cbb7..5b6941efe3b1 100644
--- a/pkgs/development/tools/build-managers/rebar3/default.nix
+++ b/pkgs/development/tools/build-managers/rebar3/default.nix
@@ -6,6 +6,7 @@
   fetchHex,
   erlang,
   makeWrapper,
+  writableTmpDirAsHomeHook,
   writeScript,
   common-updater-scripts,
   coreutils,
@@ -16,22 +17,28 @@
 }:
 
 let
-  version = "3.27.0";
-  owner = "erlang";
   deps = import ./rebar-deps.nix { inherit fetchFromGitHub fetchgit fetchHex; };
-  rebar3 = stdenv.mkDerivation rec {
+  rebar3 = stdenv.mkDerivation (finalAttrs: {
     pname = "rebar3";
-    inherit version erlang;
+    version = "3.27.0";
+
+    __structuredAttrs = true;
+    strictDeps = true;
 
     # How to obtain `sha256`:
     # nix-prefetch-url --unpack https://github.com/erlang/rebar3/archive/${version}.tar.gz
     src = fetchFromGitHub {
-      inherit owner;
-      repo = pname;
-      rev = version;
+      owner = "erlang";
+      repo = "rebar3";
+      tag = finalAttrs.version;
       sha256 = "+va3wHlAfVtl3aK6+DVkN/EgpiMxwAGUyNywaWiKTJQ=";
     };
 
+    nativeBuildInputs = [
+      erlang
+      writableTmpDirAsHomeHook
+    ];
+
     buildInputs = [ erlang ];
 
     postPatch = ''
@@ -58,22 +65,35 @@ let
     '';
 
     buildPhase = ''
-      HOME=. escript bootstrap
+      runHook preBuild
+
+      escript bootstrap
+
+      runHook postBuild
     '';
 
     checkPhase = ''
-      HOME=. escript ./rebar3 ct
+      runHook preCheck
+
+      escript ./rebar3 ct
+
+      runHook postCheck
     '';
 
     doCheck = true;
 
     installPhase = ''
+      runHook preInstall
+
       mkdir -p $out/bin
       cp rebar3 $out/bin/rebar3
+
+      runHook postInstall
     '';
 
     meta = {
       homepage = "https://github.com/rebar/rebar3";
+      changelog = "https://github.com/erlang/rebar3/releases/tag/${finalAttrs.version}";
       description = "Erlang build tool that makes it easy to compile and test Erlang applications, port drivers and releases";
       mainProgram = "rebar3";
 
@@ -105,7 +125,7 @@ let
         ]
       }
       latest=$(list-git-tags | sed -n '/[\d\.]\+/p' | sort -V | tail -1)
-      if [ "$latest" != "${version}" ]; then
+      if [ "$latest" != "${finalAttrs.version}" ]; then
         nixpkgs="$(git rev-parse --show-toplevel)"
         nix_path="$nixpkgs/pkgs/development/tools/build-managers/rebar3"
         update-source-version rebar3 "$latest" --version-key=version --print-changes --file="$nix_path/default.nix"
@@ -117,7 +137,7 @@ let
         echo "rebar3 is already up-to-date"
       fi
     '';
-  };
+  });
 
   # Alias rebar3 so we can use it as default parameter below
   _rebar3 = rebar3;
