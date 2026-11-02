From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 016/100] gitlab: simplify cargo dependency logic
Date: Mon, 02 Nov 2026 13:11:28 +0000
Message-ID: <582228.patch.747caa4c65a3@nixpkgs.nixlore.dev>
In-Reply-To: <582228@nixpkgs.nixlore.dev>
References: <582228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582228/commits/747caa4c65a3d111cdfe65f1b85c4f0476bcf574
X-GitHub-Login: airone01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 4215a96f5d605e114be1fea017ddc4a2eb6173e6)
---
 pkgs/by-name/gi/gitlab/package.nix | 113 +++++++++++------------------
 1 file changed, 41 insertions(+), 72 deletions(-)

diff --git a/pkgs/by-name/gi/gitlab/package.nix b/pkgs/by-name/gi/gitlab/package.nix
index b1ebf3b39840..52e977a62ec1 100644
--- a/pkgs/by-name/gi/gitlab/package.nix
+++ b/pkgs/by-name/gi/gitlab/package.nix
@@ -74,19 +74,12 @@ let
         attrs:
         {
           cargoDeps = rustPlatform.fetchCargoVendor {
-            src = stdenv.mkDerivation {
-              inherit (buildRubyGem { inherit (attrs) gemName version source; })
-                name
-                src
-                unpackPhase
-                nativeBuildInputs
-                ;
-              dontBuilt = true;
-              installPhase = ''
-                cp -R ext/glaz $out
-                cp Cargo.lock $out
-              '';
-            };
+            inherit (buildRubyGem { inherit (attrs) gemName version source; })
+              name
+              src
+              unpackPhase
+              nativeBuildInputs
+              ;
             hash = "sha256-ICMSzy8go3psdHklhX4n4fqgEESht/d+D05L8CKuKAc=";
           };
 
@@ -104,7 +97,7 @@ let
           ];
 
           preInstall = ''
-            export CARGO_HOME="$PWD/../.cargo/"
+            export CARGO_HOME="$NIX_BUILD_TOP/.cargo"
           '';
 
           postInstall = ''
@@ -123,20 +116,12 @@ let
 
       gitlab-glfm-markdown = attrs: {
         cargoDeps = rustPlatform.fetchCargoVendor {
-          src = stdenv.mkDerivation {
-            inherit (buildRubyGem { inherit (attrs) gemName version source; })
-              name
-              src
-              unpackPhase
-              nativeBuildInputs
-              ;
-            dontBuilt = true;
-            installPhase = ''
-              cp -R ext/gitlab_glfm_markdown $out
-              rm $out/Cargo.lock
-              cp Cargo.lock $out
-            '';
-          };
+          inherit (buildRubyGem { inherit (attrs) gemName version source; })
+            name
+            src
+            unpackPhase
+            nativeBuildInputs
+            ;
           hash = "sha256-Pl2jkn4qj+v9edjrrq2TqvUhKjnBJ5qatNKTqRzLLII=";
         };
 
@@ -154,7 +139,7 @@ let
         ];
 
         preInstall = ''
-          export CARGO_HOME="$PWD/../.cargo/"
+          export CARGO_HOME="$NIX_BUILD_TOP/.cargo"
         '';
 
         postInstall = ''
@@ -163,35 +148,26 @@ let
       };
 
       gitlab_query_language = attrs: rec {
-        cargoDeps = rustPlatform.fetchCargoVendor {
-          src = stdenv.mkDerivation {
-            inherit (buildRubyGem { inherit (attrs) gemName version source; })
-              name
-              src
-              unpackPhase
-              nativeBuildInputs
-              ;
-            installPhase = ''
-              mkdir -p $out
-              cp Cargo.lock $out
-              cp -R ext/gitlab_query_language/* $out
+        cargoDeps =
+          let
+            prev = buildRubyGem { inherit (attrs) gemName version source; };
+          in
+          rustPlatform.fetchCargoVendor {
+            inherit (prev) name src unpackPhase;
+            nativeBuildInputs = prev.nativeBuildInputs ++ [ cargo ];
+
+            # GitLab publishes a Cargo.lock for gitlab_query_language that does not contain the `source` attribute
+            # for the `glql` dependency. This is an intentional choice by them that is documented in the README.
+            # This code refetches this hash and exposes the lockfile, so that it can be used in later stages.
+            postPatch = ''
+              export CARGO_HOME="$(mktemp -d)"
+              mv Cargo.lock ext/gitlab_query_language/Cargo.lock
+              cd ext/gitlab_query_language
+              cargo fetch
             '';
-          };
-
-          # GitLab publishes a Cargo.lock for gitlab_query_lanaguage that does not contain the `source` attribute
-          # for the `glql` dependency. This is an intentional choice by them that is documented in the README.
-          # This code refetches this hash and exposes the lockfile, so that it can be used in later stages.
-          nativeBuildInputs = [ cargo ];
-          postPatch = ''
-            export CARGO_HOME="$PWD/../.cargo/"
-            cargo fetch
-          '';
-          postBuild = ''
-            cp Cargo.lock $out
-          '';
 
-          hash = "sha256-AbGa+nUf5aEmHTbAYIyPv3+E0ldeybODZsZ4EqG6eBI=";
-        };
+            hash = "sha256-AbGa+nUf5aEmHTbAYIyPv3+E0ldeybODZsZ4EqG6eBI=";
+          };
 
         postPatch = ''
           cp ${cargoDeps}/Cargo.lock .
@@ -210,7 +186,7 @@ let
         # before rustc ran.
         # This fixes this and makes the rustc invocation work.
         preInstall = ''
-          export CARGO_HOME="$PWD/../.cargo/"
+          export CARGO_HOME="$NIX_BUILD_TOP/.cargo"
           # Unpack
           tar xvf $gempkg
           # Modify
@@ -236,21 +212,14 @@ let
           ''
             substituteInPlace lib/prometheus/client/page_size.rb --replace "getconf" "${lib.getBin getconf}/bin/getconf"
           '';
+
         cargoDeps = rustPlatform.fetchCargoVendor {
-          src = stdenv.mkDerivation {
-            inherit (buildRubyGem { inherit (attrs) gemName version source; })
-              name
-              src
-              unpackPhase
-              nativeBuildInputs
-              ;
-            dontBuilt = true;
-            installPhase = ''
-              cp -R ext/fast_mmaped_file_rs $out
-              rm $out/Cargo.lock
-              cp Cargo.lock $out
-            '';
-          };
+          inherit (buildRubyGem { inherit (attrs) gemName version source; })
+            name
+            src
+            unpackPhase
+            nativeBuildInputs
+            ;
           hash = "sha256-pEgmtBnvLjc2xG26hdLQnJOJDFv8YaYlOW/OYqJL98I=";
         };
 
@@ -266,7 +235,7 @@ let
         ];
 
         preInstall = ''
-          export CARGO_HOME="$PWD/../.cargo/"
+          export CARGO_HOME="$NIX_BUILD_TOP/.cargo"
         '';
 
         postInstall = ''
