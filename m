From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fetchFirefoxAddon: enable strictDeps, enable structuredAttrs, use stdenvNoCC
Date: Fri, 14 Aug 2026 20:29:54 +0000
Message-ID: <552765.patch.28a5569acacf@nixpkgs.nixlore.dev>
In-Reply-To: <552765@nixpkgs.nixlore.dev>
References: <552765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552765/commits/28a5569acacfef6422ecdd106ee07872ab0e1c78
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/fetchfirefoxaddon/default.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/build-support/fetchfirefoxaddon/default.nix b/pkgs/build-support/fetchfirefoxaddon/default.nix
index de1375d767f1..f55278916310 100644
--- a/pkgs/build-support/fetchfirefoxaddon/default.nix
+++ b/pkgs/build-support/fetchfirefoxaddon/default.nix
@@ -1,5 +1,5 @@
 {
-  stdenv,
+  stdenvNoCC,
   fetchurl,
   jq,
   strip-nondeterminism,
@@ -35,7 +35,7 @@ let
           ;
       };
 in
-stdenv.mkDerivation {
+stdenvNoCC.mkDerivation {
   inherit name;
 
   passthru = {
@@ -62,4 +62,7 @@ stdenv.mkDerivation {
     unzip
     zip
   ];
+
+  strictDeps = true;
+  __structuredAttrs = true;
 }
