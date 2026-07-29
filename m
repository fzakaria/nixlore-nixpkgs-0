From: "Thiago Kenji Okada" <thiagokokada@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos-rebuild-ng: use os.statx and stx_btime when available
Date: Wed, 29 Jul 2026 16:22:21 +0000
Message-ID: <547136.patch.e21a0e20aef9@nixpkgs.nixlore.dev>
In-Reply-To: <547136@nixpkgs.nixlore.dev>
References: <547136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547136/commits/e21a0e20aef908a1465675f86f86c4eb4aef68f7
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Python 3.15's has a new `os.statx` call that maps `stx_btime` on Linux.
This should fix the issues we are seeing when the user runs
`nix-collect-garbage` to delete old generations, since Nix updates the
ctime of the generation symlinks but not the btime.
---
 .../ni/nixos-rebuild-ng/src/nixos_rebuild/nix.py  | 15 +++++++++++++--
 1 file changed, 13 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/nix.py b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/nix.py
index eb59898b8561..795e8244f660 100644
--- a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/nix.py
+++ b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/nix.py
@@ -11,7 +11,7 @@ from pathlib import Path
 from string import Template
 from subprocess import PIPE, CalledProcessError
 from textwrap import dedent
-from typing import Final, Literal
+from typing import Any, Final, Literal
 
 from . import tmpdir
 from .elevate import NO_ELEVATOR, PRESERVE_ENV, Elevator
@@ -432,11 +432,22 @@ def get_generations(profile: Profile) -> list[Generation]:
     if not profile.path.exists():
         raise NixOSRebuildError(f"no profile '{profile.name}' found")
 
+    def btime_or_ctime(path: Path) -> float:
+        # https://github.com/NixOS/nixpkgs/issues/435555
+        statx: Any = getattr(os, "statx", None)
+        statx_btime: int | None = getattr(os, "STATX_BTIME", None)
+
+        if statx and statx_btime:
+            result = statx(path, mask=statx_btime)
+            return float(result.stx_btime)
+
+        return os.stat(path).st_ctime
+
     def parse_path(path: Path, profile: Profile) -> Generation:
         entry_id = path.name.split("-")[1]
         current = path.name == profile.path.readlink().name
         timestamp = datetime.fromtimestamp(
-            timestamp=path.stat().st_ctime,
+            timestamp=btime_or_ctime(path),
             tz=local_tz,
         ).strftime("%Y-%m-%d %H:%M:%S")
 
