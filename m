From: "Abiria" <oro3673@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] github-linguist: fix gem extension build warnings
Date: Fri, 08 Aug 2025 04:57:21 +0000
Message-ID: <431923.patch.1277ecfcaa8e@nixpkgs.nixlore.dev>
In-Reply-To: <431923@nixpkgs.nixlore.dev>
References: <431923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431923/commits/1277ecfcaa8e6e2226d417781f443c8f6deaf55b
X-GitHub-Login: abiriadev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/github-linguist/package.nix | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gi/github-linguist/package.nix b/pkgs/by-name/gi/github-linguist/package.nix
index d6f8864e943d..991c1f610dd6 100644
--- a/pkgs/by-name/gi/github-linguist/package.nix
+++ b/pkgs/by-name/gi/github-linguist/package.nix
@@ -3,7 +3,7 @@
   fetchFromGitHub,
   buildRubyGem,
   bundlerEnv,
-  ruby,
+  ruby_3_4,
 }:
 
 let
@@ -21,12 +21,20 @@ let
     gemfile = "${src}/Gemfile";
     lockfile = ./Gemfile.lock;
     gemset = ./gemset.nix;
+    inherit ruby;
   };
 
+  ruby = ruby_3_4;
+
 in
 buildRubyGem rec {
   name = "${gemName}-${version}";
-  inherit gemName version src;
+  inherit
+    gemName
+    version
+    src
+    ruby
+    ;
 
   doInstallCheck = true;
   dontBuild = false;
