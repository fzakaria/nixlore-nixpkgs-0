From: "Thiago Kenji Okada" <thiagokokada@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos-rebuild-ng: support `--target-host` for `list-generations`
Date: Sat, 26 Sep 2026 15:01:39 +0000
Message-ID: <567183.patch.27451074f3db@nixpkgs.nixlore.dev>
In-Reply-To: <567183@nixpkgs.nixlore.dev>
References: <567183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567183/commits/27451074f3db358a80a399c837510d5666386d66
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../src/nixos_rebuild/__init__.py             |  1 +
 .../nixos-rebuild-ng/src/nixos_rebuild/nix.py | 28 +++++++++++--------
 2 files changed, 18 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/__init__.py b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/__init__.py
index 8e9d6b6bf34d..282ff4452797 100644
--- a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/__init__.py
+++ b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/__init__.py
@@ -325,6 +325,7 @@ def parse_args(
         Action.DRY_ACTIVATE.value,
         Action.BUILD_VM.value,
         Action.BUILD_VM_WITH_BOOTLOADER.value,
+        Action.LIST_GENERATIONS.value,
     ):
         parser.error(
             f"--target-host/--build-host is not supported with '{args.action}'"
diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/nix.py b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/nix.py
index 8e39a4db3fee..98ce80c08db3 100644
--- a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/nix.py
+++ b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/nix.py
@@ -5,7 +5,6 @@ import re
 import sys
 import textwrap
 import uuid
-from concurrent.futures import ThreadPoolExecutor
 from datetime import datetime
 from importlib.resources import files
 from pathlib import Path
@@ -472,7 +471,11 @@ def get_generations(
     )
 
 
-def list_generations(profile: Profile, elevate: Elevator) -> list[GenerationJson]:
+def list_generations(
+    profile: Profile,
+    target_host: Remote | None = None,
+    elevate: Elevator = NO_ELEVATOR,
+) -> list[GenerationJson]:
     """Get all NixOS generations from profile, including extra information.
 
     Includes OS information like the commit, kernel version, configuration
@@ -492,6 +495,8 @@ def list_generations(profile: Profile, elevate: Elevator) -> list[GenerationJson
             result = run_wrapper(
                 [generation_path / "sw/bin/nixos-version", "--json"],
                 capture_output=True,
+                remote=target_host,
+                elevate=elevate,
             ).stdout
             j = json.loads(result)
         except (OSError, CalledProcessError, json.JSONDecodeError) as ex:
@@ -508,15 +513,16 @@ def list_generations(profile: Profile, elevate: Elevator) -> list[GenerationJson
             current=generation.current,
         )
 
-    if generations := get_generations(profile=profile, elevate=elevate):
-        # This can be surprisingly slow, especially with lots of generations,
-        # but it is basically IO work so we can run in parallel
-        with ThreadPoolExecutor() as executor:
-            return sorted(
-                executor.map(get_generation_info, generations),
-                key=lambda x: x["generation"],
-                reverse=True,
-            )
+    if generations := get_generations(
+        profile=profile,
+        target_host=target_host,
+        elevate=elevate,
+    ):
+        return sorted(
+            map(get_generation_info, generations),
+            key=lambda x: x["generation"],
+            reverse=True,
+        )
     else:
         raise NixOSRebuildError(
             f"could not find generations for profile '{profile.name}'"
