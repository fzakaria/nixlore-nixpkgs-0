From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] maintainers/scripts/build.nix: mask by-name dirs without package.nix
Date: Tue, 03 Nov 2026 17:31:40 +0000
Message-ID: <582757.patch.eee6a615d4cf@nixpkgs.nixlore.dev>
In-Reply-To: <582757@nixpkgs.nixlore.dev>
References: <582757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582757/commits/eee6a615d4cf8daec3d54f7ba32f8e1175c5815e
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The previous commits removed `_internalCallByNamePackageFile`, which this
script overrode to skip `pkgs/by-name` entries whose `package.nix` is
missing. Git doesn't track directories, so switching branches commonly
leaves such a directory behind (empty, or holding only untracked files),
and without the override evaluation of this script fails again with:

    error: path '.../pkgs/by-name/xx/foo/package.nix' does not exist

Find those entries here and set them to `null` with an overlay instead.
This keeps the check out of `pkgs/top-level/by-name-overlay.nix`, so no
other evaluation of Nixpkgs pays for it.

See https://github.com/NixOS/nixpkgs/issues/338227.

Assisted-by: Claude Code (claude-opus-5-5)
(cherry picked from commit 4540aff9c59135e33107c8cd351d19e1d13a0032)
---
 maintainers/scripts/build.nix | 31 ++++++++++++++++++++++++++++---
 1 file changed, 28 insertions(+), 3 deletions(-)

diff --git a/maintainers/scripts/build.nix b/maintainers/scripts/build.nix
index 272e65ef4188..b7f5b40a4b09 100644
--- a/maintainers/scripts/build.nix
+++ b/maintainers/scripts/build.nix
@@ -15,9 +15,34 @@
 # nix-build build.nix --argstr maintainer <yourname> --argstr system aarch64-linux
 
 let
-  nixpkgsArgs = removeAttrs args [
-    "maintainer"
-  ];
+  lib = import ../../lib;
+
+  # Git doesn't track directories, so switching branches can leave a `pkgs/by-name/xx/foo` directory
+  # behind that is empty or holds only untracked files. The by-name overlay would then call its
+  # nonexistent `package.nix` and fail evaluation of this whole script. Mask such entries here,
+  # rather than in `pkgs/top-level/by-name-overlay.nix`, so that every other evaluation of Nixpkgs
+  # doesn't pay for the check. See <https://github.com/NixOS/nixpkgs/issues/338227>.
+  byNameDir = ../../pkgs/by-name;
+  missingByNamePackages = lib.concatMapAttrs (
+    shard: type:
+    lib.optionalAttrs (type == "directory") (
+      lib.concatMapAttrs (
+        name: _:
+        lib.optionalAttrs (!builtins.pathExists (byNameDir + "/${shard}/${name}/package.nix")) {
+          ${name} = null;
+        }
+      ) (builtins.readDir (byNameDir + "/${shard}"))
+    )
+  ) (builtins.readDir byNameDir);
+
+  nixpkgsArgs =
+    removeAttrs args [
+      "maintainer"
+      "overlays"
+    ]
+    // {
+      overlays = [ (_: _: missingByNamePackages) ] ++ args.overlays or [ ];
+    };
 
   pkgs = import ./../../default.nix nixpkgsArgs;
 
