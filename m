From: "Thiago Kenji Okada" <thiagokokada@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 39/46] nixos-rebuild-ng: make --diff works with 'dry-activate'
Date: Wed, 25 Feb 2026 19:07:20 +0000
Message-ID: <494120.patch.bee0c1144e71@nixpkgs.nixlore.dev>
In-Reply-To: <494120@nixpkgs.nixlore.dev>
References: <494120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494120/commits/bee0c1144e717aa457188860dc87a7867fd0cc6a
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also make it actually a no-op with dry-build, since it breaks this
specific command.
---
 .../src/nixos_rebuild/__init__.py                | 16 +++-------------
 1 file changed, 3 insertions(+), 13 deletions(-)

diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/__init__.py b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/__init__.py
index baf0c57c93b2..6d4c086dbc8d 100644
--- a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/__init__.py
+++ b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/__init__.py
@@ -265,22 +265,12 @@ def parse_args(
     if args.no_build_nix:
         parser_warn("--no-build-nix is deprecated, we do not build nix anymore")
 
-    if args.diff and args.action not in (
-        # case for calling build_and_activate_system
-        # except excluding DRY_BUILD and DRY_ACTIVATE,
-        # in which --diff is uniquely a no-op
-        Action.SWITCH.value,
-        Action.BOOT.value,
-        Action.TEST.value,
-        Action.BUILD.value,
-        Action.BUILD_IMAGE.value,
-        Action.BUILD_VM.value,
-        Action.BUILD_VM_WITH_BOOTLOADER.value,
-    ):
+    if args.action == Action.DRY_BUILD.value and args.diff:
         parser_warn(f"--diff is a no-op with '{args.action}'")
+        args.diff = False
 
     if args.action == Action.EDIT.value and (args.file or args.attr):
-        parser.error("--file and --attr are not supported with 'edit'")
+        parser.error(f"--file and --attr are not supported with '{args.action}'")
 
     if (args.target_host or args.build_host) and args.action not in (
         Action.SWITCH.value,
