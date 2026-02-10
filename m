From: "Elec3137" <elec3137@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] nixos-rebuild-ng: fix printing
Date: Tue, 10 Feb 2026 20:54:44 +0000
Message-ID: <489208.patch.5bcffa544789@nixpkgs.nixlore.dev>
In-Reply-To: <489208@nixpkgs.nixlore.dev>
References: <489208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489208/commits/5bcffa5447893666ff2cfe8daecd412e5dbac9d6
X-GitHub-Login: Elec3137
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

print user info (diffs) into stderr, add back missing newline
---
 pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/nix.py | 3 ++-
 pkgs/by-name/ni/nixos-rebuild-ng/src/tests/test_nix.py    | 4 +++-
 2 files changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/nix.py b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/nix.py
index b42af896d3c1..2804ea94a7b2 100644
--- a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/nix.py
+++ b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/nix.py
@@ -540,7 +540,7 @@ def list_generations(profile: Profile) -> list[GenerationJson]:
 
 def diff_closures(current_config: Path, new_config: Path, target_host: Remote | None = None):
     print(
-        f"<<< {current_config}"
+        f"<<< {current_config}\n"
         f">>> {new_config}",
         file=sys.stderr
     )
@@ -554,6 +554,7 @@ def diff_closures(current_config: Path, new_config: Path, target_host: Remote |
             new_config,
         ],
         remote=target_host,
+        stdout=sys.stderr
     )
 
 
diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/tests/test_nix.py b/pkgs/by-name/ni/nixos-rebuild-ng/src/tests/test_nix.py
index bcdefee20f77..69d29422337a 100644
--- a/pkgs/by-name/ni/nixos-rebuild-ng/src/tests/test_nix.py
+++ b/pkgs/by-name/ni/nixos-rebuild-ng/src/tests/test_nix.py
@@ -1,3 +1,4 @@
+import sys
 import textwrap
 import uuid
 from pathlib import Path
@@ -568,7 +569,8 @@ def test_diff_closures(mock_run: Mock) -> None:
             Path("/run/current-system"),
             Path("/nix/var/nix/profiles/system"),
         ],
-        remote=None
+        remote=None,
+        stdout=sys.stderr
     )
 
 
