From: "Hans Joachim Kliemeck" <h0nIg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bruno: remove reference to nodejs-source
Date: Wed, 29 Apr 2026 17:51:48 +0000
Message-ID: <514804.patch.8680ef1ee542@nixpkgs.nixlore.dev>
In-Reply-To: <514804@nixpkgs.nixlore.dev>
References: <514804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514804/commits/8680ef1ee54221b41b8c47227b4592a5eb6f0253
X-GitHub-Login: h0nIg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/br/bruno/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/br/bruno/package.nix b/pkgs/by-name/br/bruno/package.nix
index 89d0a6eb48cf..7d04720be3b7 100644
--- a/pkgs/by-name/br/bruno/package.nix
+++ b/pkgs/by-name/br/bruno/package.nix
@@ -17,6 +17,8 @@
   npm-lockfile-fix,
   jq,
   moreutils,
+  srcOnly,
+  removeReferencesTo,
 }:
 
 buildNpmPackage rec {
@@ -41,6 +43,9 @@ buildNpmPackage rec {
 
   nativeBuildInputs = [
     pkg-config
+
+    # remove references to nodejs-source
+    removeReferencesTo
   ]
   ++ lib.optional stdenv.isDarwin clang_20 # clang_21 breaks gyp builds
   ++ lib.optionals (!stdenv.hostPlatform.isDarwin) [
@@ -180,6 +185,9 @@ buildNpmPackage rec {
             size=${"$"}{s}x$s
             install -Dm644 $src/packages/bruno-electron/resources/icons/png/$size.png $out/share/icons/hicolor/$size/apps/bruno.png
           done
+
+          # remove dependency to nodejs-source
+          find "$out" -type f -exec remove-references-to -t "${srcOnly nodejs}" {} \;
         ''
     }
 
