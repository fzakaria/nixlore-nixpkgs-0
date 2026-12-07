From: "zowoq" <59103226+zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] linux: lint, format, typecheck update script
Date: Mon, 07 Dec 2026 12:24:05 +0000
Message-ID: <598741.patch.63a3d28de112@nixpkgs.nixlore.dev>
In-Reply-To: <598741@nixpkgs.nixlore.dev>
References: <598741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598741/commits/63a3d28de112f645461e911f309ebe07a4dc53b3
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

with ruff and ty

(cherry picked from commit 70a6f4762a6080482bbe404d952138b1ce96c9e4)
---
 .../linux/kernel/update-mainline.py           | 25 ++++++++-----------
 1 file changed, 11 insertions(+), 14 deletions(-)

diff --git a/pkgs/os-specific/linux/kernel/update-mainline.py b/pkgs/os-specific/linux/kernel/update-mainline.py
index 9f61236e67fa..abbdc8e02c64 100755
--- a/pkgs/os-specific/linux/kernel/update-mainline.py
+++ b/pkgs/os-specific/linux/kernel/update-mainline.py
@@ -1,7 +1,6 @@
 #!/usr/bin/env nix-shell
 #!nix-shell -i python3 -p "python3.withPackages (ps: [ ps.beautifulsoup4 ps.lxml ps.packaging ])"
-from functools import cached_property
-from itertools import groupby
+# ruff: noqa: EXE005
 import json
 import os
 import pathlib
@@ -10,10 +9,12 @@ import sys
 import urllib.request
 from dataclasses import dataclass
 from enum import Enum
+from functools import cached_property
+from itertools import groupby
 
 from bs4 import BeautifulSoup, NavigableString, Tag
-from packaging.version import parse as parse_version, Version
-
+from packaging.version import Version
+from packaging.version import parse as parse_version
 
 HERE = pathlib.Path(__file__).parent
 ROOT = HERE.parent.parent.parent.parent
@@ -60,7 +61,7 @@ def parse_release(release: Tag) -> KernelRelease | None:
     date = columns[2].get_text()
     link = columns[3].find("a")
     if link is not None and isinstance(link, Tag):
-        link = link.attrs.get("href")
+        link = str(link.attrs.get("href"))
     assert link is not None, f"link for kernel {version} is non-existent"
     eol = bool(release.find(class_="eolkernel"))
 
@@ -88,7 +89,7 @@ def get_hash(kernel: KernelRelease):
 
 
 def get_oldest_branch(kernels) -> Version:
-    return min(parse_version(v) for v in kernels.keys() if v != "testing")
+    return min(parse_version(v) for v in kernels if v != "testing")
 
 
 def predates_oldest_branch(oldest: Version, to_compare: str) -> bool:
@@ -113,13 +114,12 @@ def main():
 
     releases = release_table.find_all("tr")
     parsed_releases = [
-        parsed for release in releases
-        if (parsed := parse_release(release)) is not None
+        parsed for release in releases if (parsed := parse_release(release)) is not None
     ]
     all_kernels = json.load(VERSIONS_FILE.open())
     oldest_branch = get_oldest_branch(all_kernels)
 
-    for (branch, kernels) in groupby(parsed_releases, lambda kernel: kernel.branch):
+    for branch, kernels in groupby(parsed_releases, lambda kernel: kernel.branch):
         kernel = max(kernels, key=lambda kernel: kernel.parsed_version)
         nixpkgs_branch = branch.replace(".", "_")
 
@@ -131,16 +131,13 @@ def main():
         if predates_oldest_branch(oldest_branch, kernel.branch):
             print(
                 f"{kernel.branch} is too old and not supported anymore, skipping...",
-                file=sys.stderr
+                file=sys.stderr,
             )
             continue
 
         if old_version is None:
             if kernel.eol:
-                print(
-                    f"{kernel.branch} is EOL, not adding...",
-                    file=sys.stderr
-                )
+                print(f"{kernel.branch} is EOL, not adding...", file=sys.stderr)
                 continue
 
             message = f"linux_{nixpkgs_branch}: init at {kernel.version}"
