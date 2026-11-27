From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] fluidsynth: remove manual test data from source
Date: Fri, 27 Nov 2026 22:23:23 +0000
Message-ID: <594361.patch.ae00930f7ebc@nixpkgs.nixlore.dev>
In-Reply-To: <594361@nixpkgs.nixlore.dev>
References: <594361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594361/commits/ae00930f7ebcbaaa8ef3bec48e182062f61f22aa
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 1eb5224a3115b3c1cb0dbf9297e8809d9189bd9f)
---
 pkgs/by-name/fl/fluidsynth/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/fl/fluidsynth/package.nix b/pkgs/by-name/fl/fluidsynth/package.nix
index 338b4592d8b6..f1e0cbede521 100644
--- a/pkgs/by-name/fl/fluidsynth/package.nix
+++ b/pkgs/by-name/fl/fluidsynth/package.nix
@@ -42,8 +42,9 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "FluidSynth";
     repo = "fluidsynth";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-FsGVQlxH87P5FlCS087WQ40bA/sDlbVtG8giVZog0zM=";
+    hash = "sha256-k2KY7BWOX4b1agVfINmbbj5ENnH+KJ1U/gN8kYYPX5U=";
     fetchSubmodules = true;
+    postFetch = "rm -rf $out/test/manual"; # ~450 MB of manual test data
   };
 
   outputs = [
