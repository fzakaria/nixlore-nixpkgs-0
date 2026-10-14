From: "randomizedcoder dave.seddon.ca@gmail.com" <dave.seddon.ca@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 35/36] rocmPackages.rocmUpdateScript: handle therock tags, cap at major 10
Date: Wed, 14 Oct 2026 04:44:22 +0000
Message-ID: <573885.patch.3544b895021a@nixpkgs.nixlore.dev>
In-Reply-To: <573885@nixpkgs.nixlore.dev>
References: <573885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573885/commits/3544b895021a2483529ad626e92d4bae47343948
X-GitHub-Login: randomizedcoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The update script only matched rocm-X.Y.Z tags and refused anything above
major 7, so it could not update any package sourced from the TheRock
monorepos (therock-X.Y[.Z] tags). Accept both tag prefixes, take the
highest version rather than the newest release (a rocm-7.2.x maintenance
release can be published after therock-10.1), and make the major cap a
maxMajor argument defaulting to 10.

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/development/rocm-modules/update.nix | 17 +++++++++++++----
 1 file changed, 13 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/rocm-modules/update.nix b/pkgs/development/rocm-modules/update.nix
index 7ffc5f9a7e6c..5ce45cd2e53d 100644
--- a/pkgs/development/rocm-modules/update.nix
+++ b/pkgs/development/rocm-modules/update.nix
@@ -9,9 +9,18 @@
   owner ? finalAttrs.src.owner,
   repo ? finalAttrs.src.repo,
   page ? "releases?per_page=10",
-  # input: array of [ { tag_name: "rocm-6.x.x", }, ... ]. some entries may have bad names like rocm-test-date we want to skip
-  # output: first tag_name/name that's a proper version if any
-  filter ? "map(.tag_name // .name) | map(select(test(\"^rocm-[0-9]+\\\\.[0-9]+(\\\\.[0-9]+)?$\"))) | first | ltrimstr(\"rocm-\")",
+  # Newest major this set accepts; a newer major goes into a new rocmPackages_X.
+  maxMajor ? 10,
+  # input: array of [ { tag_name: "therock-10.1", }, { tag_name: "rocm-7.2.4" }, ... ]. some entries
+  # may have bad names like rocm-test-date we want to skip
+  # output: the highest proper version with major <= maxMajor, if any. Releases are not
+  # ordered by version (a rocm-7.2.x maintenance release can follow therock-10.1).
+  filter ? lib.concatStringsSep " | " [
+    "map(.tag_name // .name)"
+    "map(select(test(\"^(rocm|therock)-[0-9]+\\\\.[0-9]+(\\\\.[0-9]+)?$\")) | sub(\"^(rocm|therock)-\"; \"\"))"
+    "map(select((split(\".\")[0] | tonumber) <= ${toString maxMajor}))"
+    "sort_by(split(\".\") | map(tonumber)) | last // empty"
+  ],
 }:
 
 let
@@ -52,7 +61,7 @@ let
 
     >&2 echo parsed version "$version_arr" from "$version"
 
-    if (( ''${version_arr[0]} > 7 )); then
+    if (( ''${version_arr[0]} > ${toString maxMajor} )); then
       echo "'rocmPackages.${pname}' is already at its maximum allowed version.''\nAny further upgrades should go into 'rocmPackages_X.${pname}'." >&2
       exit 1
     fi
