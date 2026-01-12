From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rubyPackage: seperate pname and version
Date: Mon, 12 Jan 2026 19:28:38 +0000
Message-ID: <479452.patch.bac6a4428e73@nixpkgs.nixlore.dev>
In-Reply-To: <479452@nixpkgs.nixlore.dev>
References: <479452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479452/commits/bac6a4428e73fa7f59acc4495fa9bb17a7ca5997
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Makes it possible to query version and pname of ruby packages,
making it to the standard level of nixpkgs
---
 pkgs/development/ruby-modules/gem/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/ruby-modules/gem/default.nix b/pkgs/development/ruby-modules/gem/default.nix
index 10ea06c415bd..a3bace939814 100644
--- a/pkgs/development/ruby-modules/gem/default.nix
+++ b/pkgs/development/ruby-modules/gem/default.nix
@@ -113,7 +113,10 @@ lib.makeOverridable (
       inherit dontBuild;
       inherit dontStrip;
       inherit suffix;
+      inherit version;
       gemType = type;
+      pname = gemName;
+      name = attrs.name or "${namePrefix}${gemName}-${suffix}";
 
       nativeBuildInputs = [
         ruby
@@ -128,9 +131,6 @@ lib.makeOverridable (
       ]
       ++ buildInputs;
 
-      #name = builtins.trace (attrs.name or "no attr.name" ) "${namePrefix}${gemName}-${version}";
-      name = attrs.name or "${namePrefix}${gemName}-${suffix}";
-
       inherit src;
 
       unpackPhase =
