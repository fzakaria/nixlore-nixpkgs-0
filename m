From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] ruby: add pkgConfigModules/testMetaPkgConfig
Date: Thu, 26 Nov 2026 18:12:22 +0000
Message-ID: <593750.patch.bf21e3aebecf@nixpkgs.nixlore.dev>
In-Reply-To: <593750@nixpkgs.nixlore.dev>
References: <593750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593750/commits/bf21e3aebecff9b9ab6765b9197ded085d9cc860
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/ruby/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/interpreters/ruby/default.nix b/pkgs/development/interpreters/ruby/default.nix
index 7a09e5e60f39..f7778be7c013 100644
--- a/pkgs/development/interpreters/ruby/default.nix
+++ b/pkgs/development/interpreters/ruby/default.nix
@@ -30,6 +30,7 @@
   linuxPackages,
   libsystemtap,
   gitUpdater,
+  testers,
 }@args:
 
 let
@@ -119,6 +120,7 @@ let
           },
           useBaseRuby ? stdenv.hostPlatform != stdenv.buildPlatform,
           gitUpdater,
+          testers,
         }:
         stdenv.mkDerivation (finalAttrs: {
           pname = "ruby";
@@ -357,6 +359,7 @@ let
             platforms = lib.platforms.all;
             mainProgram = "ruby";
             knownVulnerabilities = op (lib.versionOlder ver.majMin "3.0") "This Ruby release has reached its end of life. See https://www.ruby-lang.org/en/downloads/branches/.";
+            pkgConfigModules = [ "ruby-${ver.majMin}" ];
           };
 
           passthru = rec {
@@ -386,6 +389,7 @@ let
               buildGems
               gems
               ;
+            tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
           }
           // lib.optionalAttrs useBaseRuby {
             inherit baseRuby;
