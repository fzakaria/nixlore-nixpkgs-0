From: "Moraxyc" <i@qaq.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wechat: ignore gray rollout entries in update script
Date: Wed, 02 Dec 2026 15:02:15 +0000
Message-ID: <596662.patch.fd2493f82dcb@nixpkgs.nixlore.dev>
In-Reply-To: <596662@nixpkgs.nixlore.dev>
References: <596662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596662/commits/fd2493f82dcb640599aee6c8854e69273b6331f2
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Skip MacUpdate entries in updateConfigUniMac.xml whose grayMin/grayMax
range does not cover the full 1-10000 rollout (unless ignoreGray="1" or
gray attributes are omitted), so partial rollout entries with missing
CDN artifacts do not block updates.

Assisted-by: Claude Opus 5.5
---
 pkgs/by-name/we/wechat/update.py | 29 ++++++++++++++++++++++++++---
 1 file changed, 26 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/we/wechat/update.py b/pkgs/by-name/we/wechat/update.py
index f5f3bfdc8826..26a3fbd1d1cf 100755
--- a/pkgs/by-name/we/wechat/update.py
+++ b/pkgs/by-name/we/wechat/update.py
@@ -145,16 +145,39 @@ def extract_version_linux(package_path: Path) -> str:
     raise NotImplementedError(f"Unsupported package format: {package_path.name}")
 
 
+def is_full_rollout(element: ET.Element) -> bool:
+    if element.attrib.get("ignoreGray") == "1":
+        return True
+    gray_min = element.attrib.get("grayMin")
+    gray_max = element.attrib.get("grayMax")
+    if gray_min is None and gray_max is None:
+        return True
+    try:
+        min_val = int(gray_min) if gray_min else 1
+        max_val = int(gray_max) if gray_max else 10000
+    except ValueError:
+        return False
+    return min_val <= 1 and max_val >= 10000
+
+
 def macupdate_package_url(config_xml: bytes) -> str:
     root = ET.fromstring(config_xml)
-    candidates = [
-        (int(element.attrib["version"]), element.attrib["fullurl"])
+    mac_updates = [
+        element
         for element in root.iter()
         if local_name(element.tag) == "VersionInfo"
         and element.attrib.get("name") == "MacUpdate"
     ]
-    if not candidates:
+    if not mac_updates:
         raise RuntimeError("MacUpdate not found in XPlugin update config")
+
+    candidates = [
+        (int(element.attrib["version"]), element.attrib["fullurl"])
+        for element in mac_updates
+        if is_full_rollout(element)
+    ]
+    if not candidates:
+        raise RuntimeError("No non-gray MacUpdate found in XPlugin update config")
     _, url = max(candidates)
     return url
 
