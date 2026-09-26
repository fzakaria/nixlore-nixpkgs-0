From: "Thiago Kenji Okada" <thiagokokada@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] nixos-rebuild-ng: handle JSONDecodeError
Date: Sat, 26 Sep 2026 20:40:47 +0000
Message-ID: <567238.patch.716f0c4e1800@nixpkgs.nixlore.dev>
In-Reply-To: <567238@nixpkgs.nixlore.dev>
References: <567238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567238/commits/716f0c4e1800df5d279366369f3356732853da90
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../nixos-rebuild-ng/src/nixos_rebuild/nix.py |  5 +-
 .../ni/nixos-rebuild-ng/src/tests/test_nix.py | 53 +++++++++----------
 2 files changed, 29 insertions(+), 29 deletions(-)

diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/nix.py b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/nix.py
index d157839a38b7..de6d5ff8b60e 100644
--- a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/nix.py
+++ b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/nix.py
@@ -511,15 +511,16 @@ def list_generations(profile: Profile) -> list[GenerationJson]:
             profile.path.parent / f"{profile.path.name}-{generation.id}-link"
         )
 
-        j: NixOSVersionJson = {}
+        j: NixOSVersionJson
         try:
             result = run_wrapper(
                 [generation_path / "sw/bin/nixos-version", "--json"],
                 capture_output=True,
             ).stdout
             j = json.loads(result)
-        except (OSError, CalledProcessError) as ex:
+        except (OSError, CalledProcessError, json.JSONDecodeError) as ex:
             logger.debug("could not get configuration revision: %s", ex)
+            j = {}
 
         return GenerationJson(
             generation=generation.id,
diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/tests/test_nix.py b/pkgs/by-name/ni/nixos-rebuild-ng/src/tests/test_nix.py
index 3b243678bf07..e65531090a2e 100644
--- a/pkgs/by-name/ni/nixos-rebuild-ng/src/tests/test_nix.py
+++ b/pkgs/by-name/ni/nixos-rebuild-ng/src/tests/test_nix.py
@@ -590,65 +590,64 @@ def test_list_generations(
     mock_get_generations: Mock,
     tmp_path: Path,
 ) -> None:
+    # happy path
     mock_run.return_value = CompletedProcess(
         args=[],
         returncode=0,
-        stdout=json.dumps({"nixosVersion": "26.11.20260926.dirty"}),
+        stdout=json.dumps(
+            {
+                "configurationRevision": "3f0180ea99a4c8277961825ec5fca2b50a0eca75",
+                "kernelVersion": "7.2.8",
+                "nixosVersion": "26.11.20260925.e94cb15",
+                "specialisations": ["foo", "bar"],
+            }
+        ),
     )
     assert n.list_generations(m.Profile("system", tmp_path)) == [
         {
-            "configurationRevision": "Unknown",
+            "configurationRevision": "3f0180ea99a4c8277961825ec5fca2b50a0eca75",
             "current": True,
             "date": "2024-11-07 23:54:17",
             "generation": 2,
-            "kernelVersion": "Unknown",
-            "nixosVersion": "26.11.20260926.dirty",
-            "specialisations": [],
+            "kernelVersion": "7.2.8",
+            "nixosVersion": "26.11.20260925.e94cb15",
+            "specialisations": ["foo", "bar"],
         },
         {
-            "configurationRevision": "Unknown",
+            "configurationRevision": "3f0180ea99a4c8277961825ec5fca2b50a0eca75",
             "current": False,
             "date": "2024-11-07 23:54:17",
             "generation": 1,
-            "kernelVersion": "Unknown",
-            "nixosVersion": "26.11.20260926.dirty",
-            "specialisations": [],
+            "kernelVersion": "7.2.8",
+            "nixosVersion": "26.11.20260925.e94cb15",
+            "specialisations": ["foo", "bar"],
         },
     ]
 
-    mock_run.return_value = CompletedProcess(
-        args=[],
-        returncode=0,
-        stdout=json.dumps(
-            {
-                "configurationRevision": "dirty",
-                "kernelVersion": "7.2.8",
-                "nixosVersion": "26.11.20260926.dirty",
-                "specialisations": [],
-            }
-        ),
-    )
+    # parsing invalid JSON
+    mock_run.return_value = CompletedProcess(args=[], returncode=0, stdout="garbage")
     assert n.list_generations(m.Profile("system", tmp_path)) == [
         {
-            "configurationRevision": "dirty",
+            "configurationRevision": "Unknown",
             "current": True,
             "date": "2024-11-07 23:54:17",
             "generation": 2,
-            "kernelVersion": "7.2.8",
-            "nixosVersion": "26.11.20260926.dirty",
+            "kernelVersion": "Unknown",
+            "nixosVersion": "Unknown",
             "specialisations": [],
         },
         {
-            "configurationRevision": "dirty",
+            "configurationRevision": "Unknown",
             "current": False,
             "date": "2024-11-07 23:54:17",
             "generation": 1,
-            "kernelVersion": "7.2.8",
-            "nixosVersion": "26.11.20260926.dirty",
+            "kernelVersion": "Unknown",
+            "nixosVersion": "Unknown",
             "specialisations": [],
         },
     ]
 
+    # error calling nixos-version
     mock_run.side_effect = CalledProcessError(returncode=1, cmd=[])
     assert n.list_generations(m.Profile("system", tmp_path)) == [
         {
