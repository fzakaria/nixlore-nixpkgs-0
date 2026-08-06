From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] beamPackages.lfe: 2.2.0 -> 2.2.2
Date: Thu, 06 Aug 2026 17:59:43 +0000
Message-ID: <549945.patch.572814f122b4@nixpkgs.nixlore.dev>
In-Reply-To: <549945@nixpkgs.nixlore.dev>
References: <549945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549945/commits/572814f122b4b2f375e2b11e166cc94d7e97cfd9
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/lfe/lfe/compare/v2.2.0...v2.2.2

Changelog: https://github.com/lfe/lfe/releases/tag/v2.2.2
---
 pkgs/development/interpreters/lfe/default.nix | 20 +++----------------
 1 file changed, 3 insertions(+), 17 deletions(-)

diff --git a/pkgs/development/interpreters/lfe/default.nix b/pkgs/development/interpreters/lfe/default.nix
index 1ec1f7a31f73..a464d266fb29 100644
--- a/pkgs/development/interpreters/lfe/default.nix
+++ b/pkgs/development/interpreters/lfe/default.nix
@@ -1,6 +1,5 @@
 {
   bash,
-  fetchHex,
   buildRebar3,
   config,
   coreutils,
@@ -19,24 +18,13 @@ let
     versions
     ;
 
-  version = "2.2.0";
-  hash = "sha256-47lEUVU9Api1Yj1q+Ch8aIV8kaALhst1ty8RHTwMVcI=";
+  version = "2.2.2";
+  hash = "sha256-krUjWu+wWv2+22m+YEE66myRIb7dm5ecaMm07hIlHgA=";
 
-  maximumOTPVersion = "27";
+  maximumOTPVersion = "29";
   mainVersion = versions.major (getVersion erlang);
   maxAssert = versionAtLeast maximumOTPVersion mainVersion;
 
-  proper = buildRebar3 rec {
-    name = "proper";
-    version = "1.4.0";
-
-    src = fetchHex {
-      pkg = name;
-      inherit version;
-      sha256 = "sha256-GChYQhhb0z772pfRNKXLWgiEOE2zYRn+4OPPpIhWjLs=";
-    };
-  };
-
 in
 if !config.allowAliases && !maxAssert then
   # Don't throw without aliases to not break CI.
@@ -66,8 +54,6 @@ else
       erlang
     ];
 
-    beamDeps = [ proper ];
-
     # override buildRebar3's install to let the builder use make install
     installPhase = ''
       runHook preInstall
