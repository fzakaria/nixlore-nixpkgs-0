From: "Robert Helgesson" <robert@rycee.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] balena-cli: modernize package
Date: Fri, 21 Aug 2026 13:42:39 +0000
Message-ID: <555068.patch.dd78a8907bce@nixpkgs.nixlore.dev>
In-Reply-To: <555068@nixpkgs.nixlore.dev>
References: <555068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555068/commits/dd78a8907bce8d348ffb467275a188a06e25aa16
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ba/balena-cli/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ba/balena-cli/package.nix b/pkgs/by-name/ba/balena-cli/package.nix
index 0fdf0fe2e09d..dc418e7384c1 100644
--- a/pkgs/by-name/ba/balena-cli/package.nix
+++ b/pkgs/by-name/ba/balena-cli/package.nix
@@ -20,14 +20,14 @@ let
     nodejs = nodejs_24;
   };
 in
-buildNpmPackage' rec {
+buildNpmPackage' (finalAttrs: {
   pname = "balena-cli";
   version = "25.1.6";
 
   src = fetchFromGitHub {
     owner = "balena-io";
     repo = "balena-cli";
-    rev = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-ipl8eK9DpMGd4kyr46QTMUqYfr5ghOY3u5WS1GXVeIw=";
   };
 
@@ -72,11 +72,11 @@ buildNpmPackage' rec {
       and the balena SDK, and can also be directly imported in Node.js applications.
     '';
     homepage = "https://github.com/balena-io/balena-cli";
-    changelog = "https://github.com/balena-io/balena-cli/blob/v${version}/CHANGELOG.md";
+    changelog = "https://github.com/balena-io/balena-cli/blob/v${finalAttrs.version}/CHANGELOG.md";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [
       kalebpace
     ];
     mainProgram = "balena";
   };
-}
+})
