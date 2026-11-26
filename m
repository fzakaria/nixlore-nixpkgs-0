From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] ruby.rubygems: enable strictDeps, structuredAttrs, use finalAttrs
Date: Thu, 26 Nov 2026 18:12:20 +0000
Message-ID: <593750.patch.353b8713892d@nixpkgs.nixlore.dev>
In-Reply-To: <593750@nixpkgs.nixlore.dev>
References: <593750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593750/commits/353b8713892d88f67e184a4454b47fbf2a361e61
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../interpreters/ruby/rubygems/default.nix           | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/interpreters/ruby/rubygems/default.nix b/pkgs/development/interpreters/ruby/rubygems/default.nix
index 2829ae076bd0..e65abb361abc 100644
--- a/pkgs/development/interpreters/ruby/rubygems/default.nix
+++ b/pkgs/development/interpreters/ruby/rubygems/default.nix
@@ -5,15 +5,17 @@
   stdenv,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "rubygems";
   version = "3.7.2";
 
   src = fetchurl {
-    url = "https://rubygems.org/rubygems/rubygems-${version}.tgz";
+    url = "https://rubygems.org/rubygems/rubygems-${finalAttrs.version}.tgz";
     hash = "sha256-7+zgEiWlMvS1LPh2TSCgDg0p7W+Fsz2TAt9IlqkPpas=";
   };
 
+  strictDeps = true;
+
   patches = [
     ./0001-add-post-extract-hook.patch
     ./0002-binaries-with-env-shebang.patch
@@ -32,9 +34,11 @@ stdenv.mkDerivation rec {
     ignoredVersions = "(pre|alpha|beta|rc|bundler).*";
   };
 
+  __structuredAttrs = true;
+
   meta = {
     description = "Package management framework for Ruby";
-    changelog = "https://github.com/rubygems/rubygems/blob/v${version}/CHANGELOG.md";
+    changelog = "https://github.com/rubygems/rubygems/blob/v${finalAttrs.version}/CHANGELOG.md";
     homepage = "https://rubygems.org/";
     license =
       with lib.licenses;
@@ -45,4 +49,4 @@ stdenv.mkDerivation rec {
     mainProgram = "gem";
     maintainers = with lib.maintainers; [ zimbatm ];
   };
-}
+})
