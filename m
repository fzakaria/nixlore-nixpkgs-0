From: "Marcel" <me@m4rc3l.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] flare-signal: 0.22.7 -> 0.22.8
Date: Tue, 10 Nov 2026 11:46:59 +0000
Message-ID: <586053.patch.4c0e75d636fa@nixpkgs.nixlore.dev>
In-Reply-To: <586053@nixpkgs.nixlore.dev>
References: <586053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586053/commits/4c0e75d636fac12ae2f6a4e0f75ccf35907bd0b3
X-GitHub-Login: MarcelCoding
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://gitlab.com/schmiddi-on-mobile/flare/-/compare/0.22.7...0.22.8

Changelog: https://gitlab.com/schmiddi-on-mobile/flare/-/blob/0.22.8/CHANGELOG.md
---
 pkgs/by-name/fl/flare-signal/package.nix | 17 +++++++++++++----
 1 file changed, 13 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/fl/flare-signal/package.nix b/pkgs/by-name/fl/flare-signal/package.nix
index 2dfa9ffa355b..7e9276c58be9 100644
--- a/pkgs/by-name/fl/flare-signal/package.nix
+++ b/pkgs/by-name/fl/flare-signal/package.nix
@@ -10,6 +10,9 @@
   gst_all_1,
   openssl,
   protobuf,
+  aws-lc,
+  sqlite,
+  sqlcipher,
   libspelling,
   libsecret,
   libadwaita,
@@ -24,18 +27,21 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "flare";
-  version = "0.22.7";
+  version = "0.22.8";
+
+  strictDeps = true;
+  __structuredAttrs = true;
 
   src = fetchFromGitLab {
     owner = "schmiddi-on-mobile";
     repo = "flare";
     tag = finalAttrs.version;
-    hash = "sha256-ZPL75VZf5qClJ7QJ9zMdYIS+lYb9BQAUzLLdToUyoj4=";
+    hash = "sha256-yZqILhe/6ii+4zENilFrAISOy4cPCsYoXHoVQhgJndI=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit (finalAttrs) pname version src;
-    hash = "sha256-W5+4Ho2cGmnj0xNs+xfMHh3AVP+HS7RwyXS59nw0UMk=";
+    hash = "sha256-YE5+Eqt8bHUfinScPJtjzwOMZ3W2ddeFEnFA0MFH4nY=";
   };
 
   nativeBuildInputs = [
@@ -50,6 +56,7 @@ stdenv.mkDerivation (finalAttrs: {
     rustPlatform.cargoSetupHook
     cargo
     rustc
+    protobuf
   ];
 
   buildInputs = [
@@ -58,7 +65,9 @@ stdenv.mkDerivation (finalAttrs: {
     libsecret
     libspelling
     openssl
-    protobuf
+    aws-lc
+    sqlite
+    sqlcipher
 
     # To reproduce audio messages
     gst_all_1.gstreamer
