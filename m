From: "Aliaksandr" <grubian2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] applyPatches: unpack and patch directly in $out
Date: Fri, 21 Aug 2026 14:33:31 +0000
Message-ID: <555081.patch.a2cdd7dd9944@nixpkgs.nixlore.dev>
In-Reply-To: <555081@nixpkgs.nixlore.dev>
References: <555081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555081/commits/a2cdd7dd994470f5010d41693c3ab9a5a9eec87e
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

applyPatches materialised the source tree twice: unpackPhase copied it into
the build directory, then `installPhase = "cp -R ./ $out"` copied the whole
thing again into the output. Profiling a 298 MB / 48590-file tree showed the
two copies account for ~95% of the runtime (11.0 s unpack + 8.9 s install),
while patch application is 0.07 s.

Unpack into a scratch directory inside $out instead, and promote the source
root by renaming its top-level entries. Those renames stay within a single
mount, so they are effectively free; a build-dir to store `mv` is not, since
/build and /nix/store are separate bind mounts in the sandbox and rename(2)
fails there with EXDEV, silently degrading to copy + unlink.

On linux_latest.src (153 MB xz, ~1.5 GB and ~90k files unpacked), three runs
each with the output deleted in between:

  before: 33.80 / 32.77 / 38.84 s
  after:  14.11 / 13.90 / 13.35 s

Peak disk usage is halved as well, as the tree no longer exists in the build
directory and the output at the same time.

Output NAR hashes are unchanged for a path source with symlinks, executable
bits and subdirectories, for a tarball source with a two-level sourceRoot,
for dotfiles at the top level, and for speed-cloudflare-cli.src
(fetchFromGitHub plus three fetchpatch patches).

`preUnpack` is concatenated rather than overwritten, because
lib.extendMkDerivation lets extendDrvArgs win over caller arguments and would
otherwise drop a caller's own preUnpack. No in-tree caller passes one.

Assisted-by: claude-code with claude-opus-5[1m]-high
---
 pkgs/build-support/trivial-builders/default.nix | 17 ++++++++++++++++-
 1 file changed, 16 insertions(+), 1 deletion(-)

diff --git a/pkgs/build-support/trivial-builders/default.nix b/pkgs/build-support/trivial-builders/default.nix
index b33f75e34676..e4cc1d7c51d3 100644
--- a/pkgs/build-support/trivial-builders/default.nix
+++ b/pkgs/build-support/trivial-builders/default.nix
@@ -1071,7 +1071,22 @@ rec {
           "installPhase"
         ];
 
-        installPhase = "cp -R ./ $out";
+        # Unpack and patch inside $out so the tree is materialised once, not copied out afterwards.
+        preUnpack = ''
+          mkdir -p "$out/.applyPatches-unpack"
+          cd "$out/.applyPatches-unpack"
+        ''
+        + args.preUnpack or "";
+
+        installPhase = ''
+          shopt -s dotglob nullglob
+          entries=( "$PWD"/* )
+          cd "$out"
+          if (( ''${#entries[@]} )); then
+            mv -- "''${entries[@]}" "$out/"
+          fi
+          rm -rf -- "$out/.applyPatches-unpack"
+        '';
 
         # passthru the git and hash info for nix-update, as well
         # as all the src's passthru attrs.
