From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] top-level/by-name-overlay: drop no-op empty shard check
Date: Tue, 03 Nov 2026 17:31:41 +0000
Message-ID: <582757.patch.fbf153ce6938@nixpkgs.nixlore.dev>
In-Reply-To: <582757@nixpkgs.nixlore.dev>
References: <582757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582757/commits/fbf153ce6938a58dace5d782ce3e96da6ecc4715
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`result == { }` only skips empty shard directories (`pkgs/by-name/xx`),
and those already contributed nothing, since `mapAttrs` over an empty
`readDir` result is `{ }`. It does not skip package directories that
lack a `package.nix`, which is the case from #338227; that case is now
handled in `maintainers/scripts/build.nix`.

Restore the previous `namesForShard`.

Assisted-by: Claude Code (claude-opus-5-5)
(cherry picked from commit 6011ce26d19a5d2c02afe4c751177e37b2b3c4c7)
---
 pkgs/top-level/by-name-overlay.nix | 12 +++++-------
 1 file changed, 5 insertions(+), 7 deletions(-)

diff --git a/pkgs/top-level/by-name-overlay.nix b/pkgs/top-level/by-name-overlay.nix
index c20fb9ec2e59..e0248906ba5f 100644
--- a/pkgs/top-level/by-name-overlay.nix
+++ b/pkgs/top-level/by-name-overlay.nix
@@ -29,12 +29,8 @@ let
   # Type: String -> String -> AttrsOf Path
   namesForShard =
     shard: type:
-    let
-      result = readDir (baseDirectory + "/${shard}");
-    in
-    if type != "directory" || result == { } then
-      # Ignore all non-directories and empty directories
-      # Technically only README.md is allowed as a file in the base directory, so we could alternatively:
+    if type != "directory" then
+      # Ignore all non-directories. Technically only README.md is allowed as a file in the base directory, so we could alternatively:
       # - Assume that README.md is the only file and change the condition to `shard == "README.md"` for a minor performance improvement.
       #   This would however cause very poor error messages if there's other files.
       # - Ensure that README.md is the only file, throwing a better error message if that's not the case.
@@ -42,7 +38,9 @@ let
       # Additionally in either of those alternatives, we would have to duplicate the hardcoding of "README.md"
       { }
     else
-      mapAttrs (name: _: baseDirectory + "/${shard}/${name}/package.nix") result;
+      mapAttrs (name: _: baseDirectory + "/${shard}/${name}/package.nix") (
+        readDir (baseDirectory + "/${shard}")
+      );
 
   # The attribute set mapping names to the package files defining them
   # This is defined up here in order to allow reuse of the value (it's kind of expensive to compute)
