From: "Thiago Kenji Okada" <thiagokokada@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos-rebuild-ng: refactor Profile model
Date: Sat, 29 Aug 2026 15:13:02 +0000
Message-ID: <557723.patch.2420dbadd28a@nixpkgs.nixlore.dev>
In-Reply-To: <557723@nixpkgs.nixlore.dev>
References: <557723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557723/commits/2420dbadd28a10346c35f5894c8a757a6abe7e84
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../src/nixos_rebuild/models.py                | 18 ++++++++++++------
 .../nixos-rebuild-ng/src/nixos_rebuild/nix.py  |  6 +++---
 .../nixos-rebuild-ng/src/tests/test_models.py  |  5 +++++
 3 files changed, 20 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/models.py b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/models.py
index ad0aa384d02c..56aecb868bb6 100644
--- a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/models.py
+++ b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/models.py
@@ -205,11 +205,17 @@ class Profile:
     name: str
     path: Path
 
+    @classmethod
+    def _is_custom_name(cls, name: str) -> bool:
+        return name != "system"
+
     @classmethod
     def from_arg(cls, name: str) -> Self:
-        match name:
-            case "system":
-                return cls(name, Path("/nix/var/nix/profiles/system"))
-            case _:
-                path = Path("/nix/var/nix/profiles/system-profiles") / name
-                return cls(name, path)
+        if cls._is_custom_name(name):
+            path = Path("/nix/var/nix/profiles/system-profiles") / name
+            return cls(name, path)
+        else:
+            return cls(name, Path("/nix/var/nix/profiles/system"))
+
+    def is_custom(self) -> bool:
+        return self._is_custom_name(self.name)
diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/nix.py b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/nix.py
index bf3bb9046d28..40cd1ad9e345 100644
--- a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/nix.py
+++ b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/nix.py
@@ -690,9 +690,9 @@ def set_profile(
             ).strip()
             raise NixOSRebuildError(msg)
 
-    # Using custom profile, the target profile directory may not exist so we
-    # need to create it first
-    if profile.name != "system":
+    if profile.is_custom():
+        # Using custom profile, the target profile directory may not exist yet,
+        # so we need to create it first
         run_wrapper(
             ["mkdir", "-p", profile.path.parent],
             remote=target_host,
diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/tests/test_models.py b/pkgs/by-name/ni/nixos-rebuild-ng/src/tests/test_models.py
index 2be7e0af7c6d..b2bd2702cd6a 100644
--- a/pkgs/by-name/ni/nixos-rebuild-ng/src/tests/test_models.py
+++ b/pkgs/by-name/ni/nixos-rebuild-ng/src/tests/test_models.py
@@ -217,6 +217,11 @@ def test_profile_from_arg() -> None:
     )
 
 
+def test_profile_is_custom() -> None:
+    assert not m.Profile("system", Path()).is_custom()
+    assert m.Profile("something", Path()).is_custom()
+
+
 def test_grouped_nix_args_flake_build_flags() -> None:
     """Test that flake_build_flags excludes evaluation-only flags."""
     from argparse import Namespace
