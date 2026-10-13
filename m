From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] beamPackages.rebar3: 3.27.0 -> 3.27.1
Date: Tue, 13 Oct 2026 17:11:23 +0000
Message-ID: <573691.patch.e92d4665594a@nixpkgs.nixlore.dev>
In-Reply-To: <573691@nixpkgs.nixlore.dev>
References: <573691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573691/commits/e92d4665594af27621937c92650343b9c3ac67ba
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/erlang/rebar3/releases/tag/3.27.1
(cherry picked from commit 87e3e0298ba7032a5d4a2211a7be80c8efcd0147)
---
 .../tools/build-managers/rebar3/default.nix          | 12 +++++-------
 1 file changed, 5 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/tools/build-managers/rebar3/default.nix b/pkgs/development/tools/build-managers/rebar3/default.nix
index 653aa1a8cbb7..83b1fb6aa644 100644
--- a/pkgs/development/tools/build-managers/rebar3/default.nix
+++ b/pkgs/development/tools/build-managers/rebar3/default.nix
@@ -16,20 +16,18 @@
 }:
 
 let
-  version = "3.27.0";
-  owner = "erlang";
   deps = import ./rebar-deps.nix { inherit fetchFromGitHub fetchgit fetchHex; };
   rebar3 = stdenv.mkDerivation rec {
     pname = "rebar3";
-    inherit version erlang;
+    version = "3.27.1";
 
     # How to obtain `sha256`:
     # nix-prefetch-url --unpack https://github.com/erlang/rebar3/archive/${version}.tar.gz
     src = fetchFromGitHub {
-      inherit owner;
-      repo = pname;
-      rev = version;
-      sha256 = "+va3wHlAfVtl3aK6+DVkN/EgpiMxwAGUyNywaWiKTJQ=";
+      owner = "erlang";
+      repo = "rebar3";
+      tag = version;
+      sha256 = "sQf8kI2+vYHU9AWqnpSvmA8z2XHZz0aEJdeX/m+nvf8=";
     };
 
     buildInputs = [ erlang ];
