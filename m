From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3: use meta.problems
Date: Fri, 30 Oct 2026 15:54:17 +0000
Message-ID: <581027.patch.67ceff98cc3b@nixpkgs.nixlore.dev>
In-Reply-To: <581027@nixpkgs.nixlore.dev>
References: <581027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581027/commits/67ceff98cc3b3e31240c362bfc1bb64e983a863e
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This gives nicer diagnostic messages.
---
 .../interpreters/python/cpython/default.nix   | 19 +++++++++++++------
 1 file changed, 13 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/interpreters/python/cpython/default.nix b/pkgs/development/interpreters/python/cpython/default.nix
index 81d7d51857f3..47cc42ac1804 100644
--- a/pkgs/development/interpreters/python/cpython/default.nix
+++ b/pkgs/development/interpreters/python/cpython/default.nix
@@ -875,13 +875,20 @@ stdenv.mkDerivation (finalAttrs: {
       lib.platforms.linux ++ lib.platforms.darwin ++ lib.platforms.windows ++ lib.platforms.freebsd;
     mainProgram = executable;
     teams = [ lib.teams.python ];
-    # static build on aarch64-darwin breaks with:
-    # configure: error: C compiler cannot create executables
 
-    # mingw patches only apply to Python 3.11 currently
-    broken =
-      (lib.versions.minor version != "11" && stdenv.hostPlatform.isWindows)
-      || (stdenv.hostPlatform.isStatic && stdenv.hostPlatform.isDarwin);
+    problems =
+      lib.optionalAttrs (lib.versions.minor version != "11" && stdenv.hostPlatform.isWindows) {
+        broken-mingw-patches = {
+          kind = "broken";
+          message = "mingw patches currently only apply to Python 3.11, but this is Python ${lib.versions.majorMinor version}";
+        };
+      }
+      // lib.optionalAttrs (stdenv.hostPlatform.isStatic && stdenv.hostPlatform.isDarwin) {
+        broken-darwin-static = {
+          kind = "broken";
+          message = "static build on aarch64-darwin breaks with: configure: error: C compiler cannot create executables";
+        };
+      };
 
     identifiers.cpeParts = {
       vendor = "python";
