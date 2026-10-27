From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] beamPackages.rebar3: 3.27.3 -> 3.28.0
Date: Tue, 27 Oct 2026 01:52:57 +0000
Message-ID: <579483.patch.06c7e12f66d4@nixpkgs.nixlore.dev>
In-Reply-To: <579483@nixpkgs.nixlore.dev>
References: <579483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579483/commits/06c7e12f66d41ca61dae6eb81f1f36b2348e81c2
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/erlang/rebar3/releases/tag/3.28.0

(cherry picked from commit 6325e62141eb559a469d86e95541a21108e5ff09)
---
 pkgs/development/tools/build-managers/rebar3/default.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/tools/build-managers/rebar3/default.nix b/pkgs/development/tools/build-managers/rebar3/default.nix
index d8fee64abeb4..24a91ce8321a 100644
--- a/pkgs/development/tools/build-managers/rebar3/default.nix
+++ b/pkgs/development/tools/build-managers/rebar3/default.nix
@@ -4,6 +4,7 @@
   fetchFromGitHub,
   fetchgit,
   fetchHex,
+  cacert,
   erlang,
   makeWrapper,
   writeScript,
@@ -19,7 +20,7 @@ let
   deps = import ./rebar-deps.nix { inherit fetchFromGitHub fetchgit fetchHex; };
   rebar3 = stdenv.mkDerivation rec {
     pname = "rebar3";
-    version = "3.27.3";
+    version = "3.28.0";
 
     # How to obtain `sha256`:
     # nix-prefetch-url --unpack https://github.com/erlang/rebar3/archive/${version}.tar.gz
@@ -27,7 +28,7 @@ let
       owner = "erlang";
       repo = "rebar3";
       tag = version;
-      sha256 = "Om6c2cpeFCdPAemeA965YxKXhasHbx3gHVgSh+jO2TI=";
+      sha256 = "bhNpZNBYVnM/81EERADvzUGkN9jIR7wPv/kXCC5tWO8=";
     };
 
     buildInputs = [ erlang ];
@@ -60,7 +61,8 @@ let
     '';
 
     checkPhase = ''
-      HOME=. escript ./rebar3 ct
+      HOME=. ERL_FLAGS="-public_key cacerts_path '\"${cacert}/etc/ssl/certs/ca-bundle.crt\"'" \
+        escript ./rebar3 ct
     '';
 
     doCheck = true;
