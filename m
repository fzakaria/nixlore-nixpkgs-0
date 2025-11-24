From: "skovati" <mail@skovati.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos-rebuild-ng: add `--use-prebuilt-closure` option
Date: Mon, 24 Nov 2025 07:58:44 +0000
Message-ID: <464490.patch.eca2e70e1c44@nixpkgs.nixlore.dev>
In-Reply-To: <464490@nixpkgs.nixlore.dev>
References: <464490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464490/commits/eca2e70e1c44c3614a19cac6c037fb63b1b66c98
X-GitHub-Login: skovati
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ni/nixos-rebuild-ng/src/nixos_rebuild/__init__.py  |  8 ++++++++
 .../ni/nixos-rebuild-ng/src/nixos_rebuild/services.py  | 10 ++++++++--
 2 files changed, 16 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/__init__.py b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/__init__.py
index a0e0ebed2f6e..5bd807a53496 100644
--- a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/__init__.py
+++ b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/__init__.py
@@ -98,6 +98,14 @@ def get_parser() -> tuple[argparse.ArgumentParser, dict[str, argparse.ArgumentPa
         help="Enable and build the NixOS system from nix file and use the "
         "specified attribute path from file specified by the --file option",
     )
+    main_parser.add_argument(
+        "--use-prebuilt-closure",
+        "-C",
+        help="Skips building the referenced NixOS closure and causes the "
+        "specified closure path to be activated instead. "
+        "Useful when you've just copied a closure from a build machine "
+        "or are rolling back to a previous generation"
+    )
     main_parser.add_argument(
         "--flake",
         nargs="?",
diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/services.py b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/services.py
index f1902bd30fb8..3303fc903129 100644
--- a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/services.py
+++ b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/services.py
@@ -281,7 +281,11 @@ def build_and_activate_system(
     build_attr: BuildAttr,
     grouped_nix_args: GroupedNixArgs,
 ) -> None:
-    logger.info("building the system configuration...")
+    if args.use_prebuilt_closure:
+        logger.info(f"using prebuilt system configuration at {args.use_prebuilt_closure}...")
+    else:
+        logger.info("building the system configuration...")
+
     attr = _get_system_attr(
         action=action,
         args=args,
@@ -290,7 +294,9 @@ def build_and_activate_system(
         grouped_nix_args=grouped_nix_args,
     )
 
-    if args.rollback:
+    if args.use_prebuilt_closure:
+        path_to_config = Path(args.use_prebuilt_closure)
+    elif args.rollback:
         path_to_config = _rollback_system(
             action=action,
             args=args,
