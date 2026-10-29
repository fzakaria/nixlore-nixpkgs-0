From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] paseo-relay: 0-unstable-2026-08-22 -> staging-20261028
Date: Thu, 29 Oct 2026 01:03:37 +0000
Message-ID: <580331.patch.e7c344ff374c@nixpkgs.nixlore.dev>
In-Reply-To: <580331@nixpkgs.nixlore.dev>
References: <580331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580331/commits/e7c344ff374c1786927076405221e688c01d1ada
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/paseo-relay/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/pa/paseo-relay/package.nix b/pkgs/by-name/pa/paseo-relay/package.nix
index 3664be879be4..e9d412722590 100644
--- a/pkgs/by-name/pa/paseo-relay/package.nix
+++ b/pkgs/by-name/pa/paseo-relay/package.nix
@@ -13,13 +13,13 @@ let
 in
 beamPackages.mixRelease (finalAttrs: {
   pname = "paseo-relay";
-  version = "0-unstable-2026-08-22";
+  version = "staging-20261028";
 
   src = fetchFromGitHub {
     owner = "getpaseo";
     repo = "paseo-relay";
-    rev = "3fc41c96c8c63f3a7109e832899cc57d473c4531";
-    hash = "sha256-53r3Mz1GCv5Vozbg02YfiGABn8HTvoao5R+4CxTKj3w=";
+    tag = finalAttrs.version;
+    hash = "sha256-F4PQg5vU9sI3d9XWukbINdBmhbfcehBzeUVxPKZ06Jg=";
   };
 
   mixFodDeps = beamPackages.fetchMixDeps {
@@ -32,7 +32,7 @@ beamPackages.mixRelease (finalAttrs: {
     mv $out/bin/paseo_relay $out/bin/paseo-relay
   '';
 
-  passthru.updateScript = nix-update-script { extraArgs = [ "--version=branch" ]; };
+  passthru.updateScript = nix-update-script { };
 
   meta = {
     description = "A distributed, protocol-compatible relay for Paseo";
