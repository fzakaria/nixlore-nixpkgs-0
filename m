From: "Yureka" <yureka@cyberchaos.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] electron: update.py: add --force parameter
Date: Fri, 31 Oct 2025 18:03:13 +0000
Message-ID: <457315.patch.26d4980f85e2@nixpkgs.nixlore.dev>
In-Reply-To: <457315@nixpkgs.nixlore.dev>
References: <457315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457315/commits/26d4980f85e2ed39e0f55708452c72d058e303f7
X-GitHub-Login: yuyuyureka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/electron/update.py | 18 +++++++++++-------
 1 file changed, 11 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/tools/electron/update.py b/pkgs/development/tools/electron/update.py
index 94ba8eca4fa7..2ae0c2e4664d 100755
--- a/pkgs/development/tools/electron/update.py
+++ b/pkgs/development/tools/electron/update.py
@@ -17,7 +17,8 @@ to specify the major release to be updated.
 The `update-all command updates all non-eol major releases.
 
 The `update` and `update-all` commands accept an optional `--commit`
-flag to automatically commit the changes for you.
+flag to automatically commit the changes for you, and `--force` to
+skip the up-to-date version check.
 """
 import base64
 import json
@@ -178,12 +179,13 @@ def non_eol_releases(releases: Iterable[int]) -> Iterable[int]:
     return tuple(filter(lambda x: x in supported_version_range(), releases))
 
 
-def update_source(version: str, commit: bool) -> None:
+def update_source(version: str, commit: bool, force: bool) -> None:
     """Update a given electron-source release
 
     Args:
         version: The major version number, e.g. '27'
         commit: Whether the updater should commit the result
+        force: Whether to fetch even when the version is already up-to-date
     """
     major_version = version
 
@@ -198,7 +200,7 @@ def update_source(version: str, commit: bool) -> None:
     )
 
     m, rev = get_latest_version(major_version)
-    if old_version == m["version"]:
+    if old_version == m["version"] and not force:
         print(f"{package_name} is up-to-date")
         return
 
@@ -222,13 +224,15 @@ def cli() -> None:
 @cli.command("update", help="Update a single major release")
 @click.option("-v", "--version", required=True, type=str, help="The major version, e.g. '23'")
 @click.option("-c", "--commit", is_flag=True, default=False, help="Commit the result")
-def update(version: str, commit: bool) -> None:
-    update_source(version, commit)
+@click.option("-f", "--force", is_flag=True, default=False, help="Skip up-to-date version check")
+def update(version: str, commit: bool, force: bool) -> None:
+    update_source(version, commit, force)
 
 
 @cli.command("update-all", help="Update all releases at once")
 @click.option("-c", "--commit", is_flag=True, default=False, help="Commit the result")
-def update_all(commit: bool) -> None:
+@click.option("-f", "--force", is_flag=True, default=False, help="Skip up-to-date version check")
+def update_all(commit: bool, force: bool) -> None:
     """Update all eletron-source releases at once
 
     Args:
@@ -239,7 +243,7 @@ def update_all(commit: bool) -> None:
     filtered_releases = non_eol_releases(tuple(map(lambda x: int(x), old_info.keys())))
 
     for major_version in filtered_releases:
-        update_source(str(major_version), commit)
+        update_source(str(major_version), commit, force)
 
 
 if __name__ == "__main__":
