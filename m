From: "winston" <hey@winston.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/12] gnomeExtensions: add ignorelist and caching to update script
Date: Sun, 19 Jul 2026 17:39:05 +0000
Message-ID: <543561.patch.a9b4d6ec32ca@nixpkgs.nixlore.dev>
In-Reply-To: <543561@nixpkgs.nixlore.dev>
References: <543561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543561/commits/a9b4d6ec32cab04a0faf2abee39009761736b229
X-GitHub-Login: nekowinston
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Tom Hunze <dev@thunze.de>
---
 pkgs/desktops/gnome/extensions/.gitignore     |  2 ++
 .../gnome/extensions/update-extensions.py     | 24 ++++++++++++++++++-
 2 files changed, 25 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/desktops/gnome/extensions/.gitignore

diff --git a/pkgs/desktops/gnome/extensions/.gitignore b/pkgs/desktops/gnome/extensions/.gitignore
new file mode 100644
index 000000000000..5a8fa7208ac7
--- /dev/null
+++ b/pkgs/desktops/gnome/extensions/.gitignore
@@ -0,0 +1,2 @@
+# cache file with scraped data from https://extensions.gnome.org
+extension-index-*.json
diff --git a/pkgs/desktops/gnome/extensions/update-extensions.py b/pkgs/desktops/gnome/extensions/update-extensions.py
index 4236218b3cb6..1d8a27a4f315 100755
--- a/pkgs/desktops/gnome/extensions/update-extensions.py
+++ b/pkgs/desktops/gnome/extensions/update-extensions.py
@@ -15,6 +15,7 @@ import subprocess
 import urllib.error
 import urllib.request
 from contextlib import contextmanager
+from datetime import datetime
 from operator import itemgetter
 from pathlib import Path
 from typing import Any
@@ -39,6 +40,11 @@ supported_versions = {
 # shell versions that we want to put into the gnomeExtensions attr set
 versions_to_merge = ["48", "49", "50"]
 
+# badly packaged extensions that are known to break `process_extension`
+ignored_extensions = [
+    "wandathefish@ke.labrie.gmail.com",
+]
+
 # Some type alias to increase readability of complex compound types
 PackageName = str
 ShellVersion = str
@@ -201,6 +207,10 @@ def process_extension(extension: dict[str, Any]) -> dict[str, Any] | None:
     """
     uuid = extension["uuid"]
 
+    # skip known bad extensions
+    if uuid in ignored_extensions:
+        return None
+
     # Yeah, there are some extensions without any releases
     if not extension["shell_version_map"]:
         return None
@@ -294,7 +304,19 @@ def scrape_extensions_index() -> list[dict[str, Any]]:
 
 
 def fetch_extensions() -> list[dict[str, Any]]:
-    raw_extensions = scrape_extensions_index()
+    raw_extensions: list[dict[str, Any]] = []
+
+    # cache the extension index, to avoid re-fetching it when processing an extension fails.
+    cache_path = f"extension-index-{datetime.today().strftime('%Y-%m-%d')}.json"
+    try:
+        with open(cache_path, "r") as f:
+            logging.info(f"Using cached extension index at {cache_path}.")
+            raw_extensions = json.load(f)
+    except FileNotFoundError:
+        logging.info("No existing extension index found, re-scraping data.")
+        raw_extensions = scrape_extensions_index()
+        with open(cache_path, "w") as f:
+            json.dump(raw_extensions, f)
 
     logging.info(f"Downloaded {len(raw_extensions)} extensions. Processing …")
     processed_extensions: list[dict[str, Any]] = []
