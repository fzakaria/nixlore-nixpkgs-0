From: "Matt Sturgeon" <matt@sturgeon.me.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] jetbrains.updater: generalize `run_command` parameter types
Date: Sun, 11 Oct 2026 23:16:19 +0000
Message-ID: <573005.patch.ad3247189e61@nixpkgs.nixlore.dev>
In-Reply-To: <573005@nixpkgs.nixlore.dev>
References: <573005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573005/commits/ad3247189e6178419d4d724b5656dc62a05dcca4
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Caught by typechecking.
---
 .../jetbrains/updater/jetbrains_nix_updater/util.py       | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/jetbrains/updater/jetbrains_nix_updater/util.py b/pkgs/applications/editors/jetbrains/updater/jetbrains_nix_updater/util.py
index 1031d9b77240..685247f2761a 100644
--- a/pkgs/applications/editors/jetbrains/updater/jetbrains_nix_updater/util.py
+++ b/pkgs/applications/editors/jetbrains/updater/jetbrains_nix_updater/util.py
@@ -1,6 +1,7 @@
 import subprocess
 import sys
-from collections.abc import Iterable
+from collections.abc import Iterable, Sequence
+from os import PathLike
 from pathlib import Path
 
 from jetbrains_nix_updater.config import UpdaterConfig
@@ -10,7 +11,10 @@ class UpdateScriptBlockException(Exception):
     "Raised when an update-script-{start,end} block is malformed"
 
 
-def run_command(cmd: list[str], **kwargs) -> str:
+def run_command(
+    cmd: Sequence[str | bytes | PathLike[str] | PathLike[bytes]],
+    **kwargs,
+) -> str:
     result = subprocess.run(cmd, capture_output=True, check=True, text=True, **kwargs)
     return result.stdout.strip()
 
