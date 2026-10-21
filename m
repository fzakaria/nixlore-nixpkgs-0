From: "Thiago Kenji Okada" <thiagokokada@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos-rebuild-ng: disable reexec when using --store-path
Date: Wed, 21 Oct 2026 14:45:33 +0000
Message-ID: <576873.patch.8e67c9d33260@nixpkgs.nixlore.dev>
In-Reply-To: <576873@nixpkgs.nixlore.dev>
References: <576873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576873/commits/8e67c9d332607fd29a1620e2f3d6837796bf5f3c
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alternative for #567871.
---
 .../ni/nixos-rebuild-ng/src/nixos_rebuild/__init__.py       | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/__init__.py b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/__init__.py
index 8e9d6b6bf34d..a55490e81a1e 100644
--- a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/__init__.py
+++ b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/__init__.py
@@ -368,7 +368,9 @@ def execute(argv: list[str]) -> None:
     # the user may reasonably expect that no code from the Nixpkgs tree is
     # executed, so it's safe to run nixos-rebuild against a potentially
     # untrusted tree.
-    can_run = action in (Action.SWITCH, Action.BOOT, Action.TEST)
+    can_run = (
+        action in (Action.SWITCH, Action.BOOT, Action.TEST) and not args.store_path
+    )
 
     # Re-exec to a newer version of the script before building to ensure we get
     # the latest fixes
@@ -388,7 +390,7 @@ def execute(argv: list[str]) -> None:
     if flake and (args.upgrade or args.upgrade_all):
         logger.warning("'--upgrade(-all)' flag has no effect for flake-based systems")
 
-    if can_run and not flake and not args.store_path:
+    if can_run and not flake:
         services.write_version_suffix(grouped_nix_args)
 
     match action:
