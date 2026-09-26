From: "Thiago Kenji Okada" <thiagokokada@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixos-rebuild-ng: remove profile path check in `nix.get_generations()`
Date: Sat, 26 Sep 2026 15:01:38 +0000
Message-ID: <567183.patch.ca2b37b0542d@nixpkgs.nixlore.dev>
In-Reply-To: <567183@nixpkgs.nixlore.dev>
References: <567183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567183/commits/ca2b37b0542deea41f086415440da4fc20b7d396
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This check is incorrect for remote targets (we need to check the remote
not the local if the profile path exists).

Moving the check to the callers of the function instead when we return
no generations.
---
 .../nixos-rebuild-ng/src/nixos_rebuild/nix.py | 25 +++++++++----------
 .../src/nixos_rebuild/services.py             |  4 ++-
 2 files changed, 15 insertions(+), 14 deletions(-)

diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/nix.py b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/nix.py
index 164a20679acc..8e39a4db3fee 100644
--- a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/nix.py
+++ b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/nix.py
@@ -442,9 +442,6 @@ def get_generations(
     Includes generation ID (e.g.: 1, 2), timestamp (e.g.: when it was created)
     and if this is the current active profile or not.
     """
-    if not profile.path.exists():
-        raise NixOSRebuildError(f"no profile '{profile.name}' found")
-
     # `nix-env --list-generations` historically needed root to run.
     # This was fixed in https://github.com/NixOS/nix/pull/16523, but just in
     # case the user has some old `nix` version for some reason, we still
@@ -511,16 +508,18 @@ def list_generations(profile: Profile, elevate: Elevator) -> list[GenerationJson
             current=generation.current,
         )
 
-    # This can be surprisingly slow, especially with lots of generations,
-    # but it is basically IO work so we can run in parallel
-    with ThreadPoolExecutor() as executor:
-        return sorted(
-            executor.map(
-                get_generation_info,
-                get_generations(profile=profile, elevate=elevate),
-            ),
-            key=lambda x: x["generation"],
-            reverse=True,
+    if generations := get_generations(profile=profile, elevate=elevate):
+        # This can be surprisingly slow, especially with lots of generations,
+        # but it is basically IO work so we can run in parallel
+        with ThreadPoolExecutor() as executor:
+            return sorted(
+                executor.map(get_generation_info, generations),
+                key=lambda x: x["generation"],
+                reverse=True,
+            )
+    else:
+        raise NixOSRebuildError(
+            f"could not find generations for profile '{profile.name}'"
         )
 
 
diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/services.py b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/services.py
index 21f3231d807b..1468a26ea8ba 100644
--- a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/services.py
+++ b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/services.py
@@ -146,7 +146,9 @@ def _rollback_system(
             if maybe_path_to_config:
                 path_to_config = maybe_path_to_config
             else:
-                raise NixOSRebuildError("could not find previous generation")
+                raise NixOSRebuildError(
+                    f"could not find previous generation for profile '{profile.name}'"
+                )
 
     return path_to_config
 
