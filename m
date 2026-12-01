From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] liblc3: enable strictDeps, __structuredAttrs, modernize
Date: Tue, 01 Dec 2026 10:01:25 +0000
Message-ID: <596037.patch.b10ccdbe2227@nixpkgs.nixlore.dev>
In-Reply-To: <596037@nixpkgs.nixlore.dev>
References: <596037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596037/commits/b10ccdbe2227e063bc2b4dda6462ca1f737e3e91
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No change in CA hash of the output (when cherry-picked onto master).

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
(cherry picked from commit d9008dd89f724d82537505f1862c0d6d929fc45f)
---
 pkgs/by-name/li/liblc3/package.nix | 21 ++++++++++++---------
 1 file changed, 12 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/li/liblc3/package.nix b/pkgs/by-name/li/liblc3/package.nix
index 62d1a1831bc7..143dfcbb13b5 100644
--- a/pkgs/by-name/li/liblc3/package.nix
+++ b/pkgs/by-name/li/liblc3/package.nix
@@ -4,21 +4,18 @@
   fetchFromGitHub,
   meson,
   ninja,
+  testers,
 }:
 
-let
-  name = "liblc3";
+stdenv.mkDerivation (finalAttrs: {
+  pname = "liblc3";
   version = "1.1.3";
-in
-stdenv.mkDerivation {
-  pname = name;
-  version = version;
 
   src = fetchFromGitHub {
     owner = "google";
     repo = "liblc3";
-    rev = "v${version}";
-    sha256 = "sha256-4KsvCQ1JZaj0yCT7En7ZcNk0rA8LyDwwcSga2IoVd6A=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-4KsvCQ1JZaj0yCT7En7ZcNk0rA8LyDwwcSga2IoVd6A=";
   };
 
   outputs = [
@@ -31,11 +28,17 @@ stdenv.mkDerivation {
     ninja
   ];
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  passthru.tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
+
   meta = {
     description = "LC3 (Low Complexity Communication Codec) is an efficient low latency audio codec";
     homepage = "https://github.com/google/liblc3";
     license = lib.licenses.asl20;
     platforms = lib.platforms.unix;
     maintainers = with lib.maintainers; [ jansol ];
+    pkgConfigModules = [ "lc3" ];
   };
-}
+})
