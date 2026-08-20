From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/13] yaziPlugins: support nested plugin sources in updater
Date: Thu, 20 Aug 2026 20:19:23 +0000
Message-ID: <554809.patch.5801984185b5@nixpkgs.nixlore.dev>
In-Reply-To: <554809@nixpkgs.nixlore.dev>
References: <554809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554809/commits/5801984185b589070bca3b7b3d86ba41f492d64a
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Check repository-root and pname-based paths before rejecting a release.
---
 pkgs/by-name/ya/yazi/plugins/update.py | 15 ++++++++++-----
 1 file changed, 10 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ya/yazi/plugins/update.py b/pkgs/by-name/ya/yazi/plugins/update.py
index c7d7b8ca57cf..27b55a4038ad 100755
--- a/pkgs/by-name/ya/yazi/plugins/update.py
+++ b/pkgs/by-name/ya/yazi/plugins/update.py
@@ -111,12 +111,17 @@ def fetch_plugin_content(
     headers: dict[str, str],
 ) -> str:
     """Fetch the plugin's main.lua content from GitHub"""
-    plugin_path = f"{plugin_pname}/" if owner == "yazi-rs" else ""
-    content_data = github_get(owner, repo, f"contents/{plugin_path}main.lua", headers, {"ref": ref})
-    if not isinstance(content_data, dict) or "content" not in content_data:
-        raise RuntimeError(f"Could not fetch main.lua at {ref}")
+    paths = [f"{plugin_pname}/main.lua", "main.lua"] if owner == "yazi-rs" else [
+        "main.lua",
+        f"{plugin_pname}/main.lua",
+    ]
 
-    return base64.b64decode(content_data["content"]).decode("utf-8")
+    for path in paths:
+        content_data = github_get(owner, repo, f"contents/{path}", headers, {"ref": ref}, allow_404=True)
+        if isinstance(content_data, dict) and "content" in content_data:
+            return base64.b64decode(content_data["content"]).decode("utf-8")
+
+    raise RuntimeError(f"Could not fetch main.lua at {ref}")
 
 
 def check_version_compatibility(plugin_content: str, plugin_name: str, yazi_version: str) -> str:
