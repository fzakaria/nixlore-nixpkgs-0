From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] beamPackages.rebar3: 3.27.3 -> 3.28.0
Date: Mon, 26 Oct 2026 03:06:38 +0000
Message-ID: <579064.patch.6325e62141eb@nixpkgs.nixlore.dev>
In-Reply-To: <579064@nixpkgs.nixlore.dev>
References: <579064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579064/commits/6325e62141eb559a469d86e95541a21108e5ff09
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/erlang/rebar3/releases/tag/3.28.0
---
 pkgs/development/tools/build-managers/rebar3/default.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/tools/build-managers/rebar3/default.nix b/pkgs/development/tools/build-managers/rebar3/default.nix
index 89a82dfb073b..4c30ac6c068e 100644
--- a/pkgs/development/tools/build-managers/rebar3/default.nix
+++ b/pkgs/development/tools/build-managers/rebar3/default.nix
@@ -4,6 +4,7 @@
   fetchFromGitHub,
   fetchgit,
   fetchHex,
+  cacert,
   erlang,
   makeWrapper,
   writableTmpDirAsHomeHook,
@@ -20,7 +21,7 @@ let
   deps = import ./rebar-deps.nix { inherit fetchFromGitHub fetchgit fetchHex; };
   rebar3 = stdenv.mkDerivation (finalAttrs: {
     pname = "rebar3";
-    version = "3.27.3";
+    version = "3.28.0";
 
     __structuredAttrs = true;
     strictDeps = true;
@@ -31,7 +32,7 @@ let
       owner = "erlang";
       repo = "rebar3";
       tag = finalAttrs.version;
-      sha256 = "Om6c2cpeFCdPAemeA965YxKXhasHbx3gHVgSh+jO2TI=";
+      sha256 = "bhNpZNBYVnM/81EERADvzUGkN9jIR7wPv/kXCC5tWO8=";
     };
 
     nativeBuildInputs = [
@@ -75,7 +76,8 @@ let
     checkPhase = ''
       runHook preCheck
 
-      escript ./rebar3 ct
+      ERL_FLAGS="-public_key cacerts_path '\"${cacert}/etc/ssl/certs/ca-bundle.crt\"'" \
+        escript ./rebar3 ct
 
       runHook postCheck
     '';
