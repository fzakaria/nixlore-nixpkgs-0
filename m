From: "Matt Sturgeon" <matt@sturgeon.me.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] jetbrains.updater: introduce HashedUrl dataclass
Date: Sun, 11 Oct 2026 23:16:23 +0000
Message-ID: <573006.patch.29f561543124@nixpkgs.nixlore.dev>
In-Reply-To: <573006@nixpkgs.nixlore.dev>
References: <573006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573006/commits/29f56154312454f8399cdd30f83fec86e89f5aa5
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Responsible for lazily fetching SHA-256 and computing SRI-format hash.

We drop `slots=True` to enable `__dict__`, needed for
`@cached_property`.
---
 .../updater/jetbrains_nix_updater/fetcher.py  | 36 ++++++++++---------
 .../jetbrains_nix_updater/update_bin.py       | 10 ++----
 2 files changed, 23 insertions(+), 23 deletions(-)

diff --git a/pkgs/applications/editors/jetbrains/updater/jetbrains_nix_updater/fetcher.py b/pkgs/applications/editors/jetbrains/updater/jetbrains_nix_updater/fetcher.py
index 3d1182cf3d73..dc7c4a9ae414 100644
--- a/pkgs/applications/editors/jetbrains/updater/jetbrains_nix_updater/fetcher.py
+++ b/pkgs/applications/editors/jetbrains/updater/jetbrains_nix_updater/fetcher.py
@@ -1,5 +1,6 @@
 import dataclasses
 import sys
+from functools import cached_property
 from urllib import request
 from urllib.error import HTTPError
 
@@ -9,32 +10,35 @@ from packaging import version
 
 from jetbrains_nix_updater.config import SUPPORTED_SYSTEMS
 from jetbrains_nix_updater.ides import Ide
-from jetbrains_nix_updater.util import one_or_more
+from jetbrains_nix_updater.util import convert_hash_to_sri, one_or_more
 
 UPDATES_URL = "https://www.jetbrains.com/updates/updates.xml"
 
 
-class NoUrlForSystemException(Exception):
-    "raised when there is no URL available for a specific system"
+@dataclasses.dataclass
+class HashedUrl:
+    url: str
 
+    @cached_property
+    def sri_hash(self) -> str:
+        return convert_hash_to_sri(self.sha256)
 
-@dataclasses.dataclass(slots=True)
-class VersionInfo:
-    version: str
-    build_number: str
-    urls: dict[str, str]
-
-    def download_sha256(self, system: str) -> str:
-        url = self.urls.get(system)
-        if url is None:
-            raise NoUrlForSystemException(f"No URL available for {system}")
-        print(f"[.] Downloading sha256 for {url}")
-        url = f"{url}.sha256"
+    @cached_property
+    def sha256(self) -> str:
+        print(f"[.] Downloading sha256 for {self.url}", file=sys.stderr)
+        url = f"{self.url}.sha256"
         download_response = requests.get(url)
         download_response.raise_for_status()
         return download_response.content.decode("UTF-8").split(" ")[0]
 
 
+@dataclasses.dataclass
+class VersionInfo:
+    version: str
+    build_number: str
+    urls: dict[str, HashedUrl]
+
+
 class VersionFetcher:
     # Cached updates.xml content
     _channels: dict | None = None
@@ -82,7 +86,7 @@ class VersionFetcher:
                     version_number,
                 )
                 if download_url:
-                    download_urls[system] = download_url
+                    download_urls[system] = HashedUrl(url=download_url)
                 elif not ignore_no_url_error:
                     print(
                         f"[!] no valid URL found for '{ide.name}' for '{system}'! make sure `updater/updateInfo.json` contains an entry and is correct.",
diff --git a/pkgs/applications/editors/jetbrains/updater/jetbrains_nix_updater/update_bin.py b/pkgs/applications/editors/jetbrains/updater/jetbrains_nix_updater/update_bin.py
index 9ed68329abf6..de78f571f96f 100644
--- a/pkgs/applications/editors/jetbrains/updater/jetbrains_nix_updater/update_bin.py
+++ b/pkgs/applications/editors/jetbrains/updater/jetbrains_nix_updater/update_bin.py
@@ -3,11 +3,7 @@ import sys
 from jetbrains_nix_updater.config import UpdaterConfig
 from jetbrains_nix_updater.fetcher import VersionInfo
 from jetbrains_nix_updater.ides import Ide
-from jetbrains_nix_updater.util import (
-    UpdateScriptBlockException,
-    convert_hash_to_sri,
-    replace_blocks,
-)
+from jetbrains_nix_updater.util import UpdateScriptBlockException, replace_blocks
 
 
 def run_bin_update(ide: Ide, info: VersionInfo, config: UpdaterConfig) -> bool:
@@ -15,8 +11,8 @@ def run_bin_update(ide: Ide, info: VersionInfo, config: UpdaterConfig) -> bool:
     for system, url in info.urls.items():
         urls_nix += f"""
         {system} = {{
-          url = "{url}";
-          hash = "{convert_hash_to_sri(info.download_sha256(system))}";
+          url = "{url.url}";
+          hash = "{url.sri_hash}";
         }};"""
 
     try:
