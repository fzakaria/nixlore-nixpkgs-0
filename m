From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] beam26Packages.rebar3: 3.25.1 -> 3.26.0
Date: Mon, 12 Jan 2026 15:07:10 +0000
Message-ID: <479382.patch.ec153512360b@nixpkgs.nixlore.dev>
In-Reply-To: <479382@nixpkgs.nixlore.dev>
References: <479382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479382/commits/ec153512360bd496650fb08f4dfdb1dd560a11f6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/build-managers/rebar3/default.nix | 8 +++-----
 1 file changed, 3 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/tools/build-managers/rebar3/default.nix b/pkgs/development/tools/build-managers/rebar3/default.nix
index 69444502147d..e9b6b2870376 100644
--- a/pkgs/development/tools/build-managers/rebar3/default.nix
+++ b/pkgs/development/tools/build-managers/rebar3/default.nix
@@ -12,12 +12,11 @@
   git,
   gnused,
   nix,
-  nixfmt,
   rebar3-nix,
 }:
 
 let
-  version = "3.25.1";
+  version = "3.26.0";
   owner = "erlang";
   deps = import ./rebar-deps.nix { inherit fetchFromGitHub fetchgit fetchHex; };
   rebar3 = stdenv.mkDerivation rec {
@@ -30,7 +29,7 @@ let
       inherit owner;
       repo = pname;
       rev = version;
-      sha256 = "Wpg8MDVwum/cBpwbcY3Cjt2JkuQHEp7wxbZKgyP6crc=";
+      sha256 = "PDWJFSe8xEUwHcN10PUz6c5EWZLIrKTVqM0xExk9nJs=";
     };
 
     buildInputs = [ erlang ];
@@ -95,7 +94,6 @@ let
           git
           gnused
           nix
-          nixfmt
           (rebar3WithPlugins { globalPlugins = [ rebar3-nix ]; })
         ]
       }
@@ -107,7 +105,7 @@ let
         tmpdir=$(mktemp -d)
         cp -R $(nix-build $nixpkgs --no-out-link -A rebar3.src)/* "$tmpdir"
         (cd "$tmpdir" && rebar3 as test nix lock -o "$nix_path/rebar-deps.nix")
-        nixfmt "$nix_path/rebar-deps.nix"
+        nix run -f $nixpkgs/ci fmt.pkg "$nix_path/rebar-deps.nix"
       else
         echo "rebar3 is already up-to-date"
       fi
