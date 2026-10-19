From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] fluidsynth: remove manual test data from source
Date: Mon, 19 Oct 2026 22:46:08 +0000
Message-ID: <576152.patch.1eb5224a3115@nixpkgs.nixlore.dev>
In-Reply-To: <576152@nixpkgs.nixlore.dev>
References: <576152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576152/commits/1eb5224a3115b3c1cb0dbf9297e8809d9189bd9f
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
