From: "cinereal" <cinereal@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] buildRubyGem: set meta.license from the gemspec licenses
Date: Tue, 20 Oct 2026 20:47:51 +0000
Message-ID: <576545.patch.8ff8e44dbec8@nixpkgs.nixlore.dev>
In-Reply-To: <576545@nixpkgs.nixlore.dev>
References: <576545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576545/commits/8ff8e44dbec8d11793786b8ccf7058ff3ff74db5
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`bundix` can write the `licenses` of each gemspec to `gemset.nix`. Map the
names that are SPDX identifiers to `meta.license`. Ignore the other names,
because nixpkgs considers an unknown license to be unfree. `licenses` is not
given to the derivation, so no gem is rebuilt.

Assisted-by: Claude:claude-opus-5-5
Claude-Session: https://claude.ai/code/session_017suXJrdCohj4k1zNZaRkEg
---
 pkgs/development/ruby-modules/gem/default.nix | 16 +++++++++++++++-
 1 file changed, 15 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/ruby-modules/gem/default.nix b/pkgs/development/ruby-modules/gem/default.nix
index ba2a5dddcb84..b4af54051818 100644
--- a/pkgs/development/ruby-modules/gem/default.nix
+++ b/pkgs/development/ruby-modules/gem/default.nix
@@ -43,6 +43,8 @@ lib.makeOverridable (
     nativeBuildInputs ? [ ],
     buildInputs ? [ ],
     meta ? { },
+    # The license names in the gemspec, which `bundix` writes to `gemset.nix`.
+    licenses ? [ ],
     patches ? [ ],
     gemPath ? [ ],
     dontStrip ? false,
@@ -106,10 +108,21 @@ lib.makeOverridable (
 
     documentFlag = if document == [ ] then "-N" else "--document ${lib.concatStringsSep "," document}";
 
+    # The gemspec licenses that are SPDX identifiers. Gemspecs can contain other
+    # names, such as "Apache 2.0" or "BSD": a name with spaces is tried with
+    # dashes, and a name that does not match is ignored, because nixpkgs
+    # considers an unknown license to be unfree.
+    knownLicenses = lib.filter (license: license != null) (
+      map (name: lib.getLicenseFromSpdxIdOr (lib.replaceStrings [ " " ] [ "-" ] name) null) licenses
+    );
+
   in
 
   stdenv.mkDerivation (
-    (removeAttrs attrs [ "source" ])
+    (removeAttrs attrs [
+      "source"
+      "licenses"
+    ])
     // {
       inherit ruby;
       inherit dontBuild;
@@ -309,6 +322,7 @@ lib.makeOverridable (
         platforms = ruby.meta.platforms;
         mainProgram = gemName;
       }
+      // lib.optionalAttrs (knownLicenses != [ ]) { license = knownLicenses; }
       // meta;
     }
   )
