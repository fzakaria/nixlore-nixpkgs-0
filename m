From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] nixpkgs-plugin-update: ruff format
Date: Fri, 12 Dec 2025 21:31:16 +0000
Message-ID: <470251.patch.4a660f857d4f@nixpkgs.nixlore.dev>
In-Reply-To: <470251@nixpkgs.nixlore.dev>
References: <470251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470251/commits/4a660f857d4fd994d99e23dacc29411979145e4c
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Austin Horstman <khaneliman12@gmail.com>
---
 .../src/nixpkgs_plugin_update/__init__.py          | 14 ++++++++------
 1 file changed, 8 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/nixpkgs-plugin-update/nixpkgs-plugin-update/src/nixpkgs_plugin_update/__init__.py b/pkgs/development/python-modules/nixpkgs-plugin-update/nixpkgs-plugin-update/src/nixpkgs_plugin_update/__init__.py
index fb5870a1424a..ca34f52e6b8b 100644
--- a/pkgs/development/python-modules/nixpkgs-plugin-update/nixpkgs-plugin-update/src/nixpkgs_plugin_update/__init__.py
+++ b/pkgs/development/python-modules/nixpkgs-plugin-update/nixpkgs-plugin-update/src/nixpkgs_plugin_update/__init__.py
@@ -256,9 +256,9 @@ class RepoGitHub(Repo):
             assert commit_link is not None, f"No link tag found feed entry {xml!r}"
             url = urlparse(commit_link.get("href"))
             updated_tag = latest_entry.find(ATOM_UPDATED)
-            assert (
-                updated_tag is not None and updated_tag.text is not None
-            ), f"No updated tag found feed entry {xml!r}"
+            assert updated_tag is not None and updated_tag.text is not None, (
+                f"No updated tag found feed entry {xml!r}"
+            )
             updated = datetime.strptime(updated_tag.text, "%Y-%m-%dT%H:%M:%SZ")
             return Path(str(url.path)).name, updated
 
@@ -641,7 +641,7 @@ class Editor:
 
             date, last_tag = Plugin.parse_version_string(version_str)
 
-            pdesc = PluginDesc.load_from_string(config, f'{attr["homePage"]} as {name}')
+            pdesc = PluginDesc.load_from_string(config, f"{attr['homePage']} as {name}")
             p = Plugin(
                 attr["pname"],
                 checksum["rev"],
@@ -769,7 +769,7 @@ class Editor:
 
         for plugin_desc, plugin, redirect in fetched:
             # Check if plugin is a Plugin object and has normalized_name attribute
-            if isinstance(plugin, Plugin) and hasattr(plugin, 'normalized_name'):
+            if isinstance(plugin, Plugin) and hasattr(plugin, "normalized_name"):
                 result[plugin.normalized_name] = (plugin_desc, plugin, redirect)
             elif isinstance(plugin, Exception):
                 # For exceptions, we can't determine the normalized_name
@@ -777,7 +777,9 @@ class Editor:
                 log.error(f"Error fetching plugin {plugin_desc.name}: {plugin!r}")
             else:
                 # For unexpected types, log the issue
-                log.error(f"Unexpected plugin type for {plugin_desc.name}: {type(plugin)}")
+                log.error(
+                    f"Unexpected plugin type for {plugin_desc.name}: {type(plugin)}"
+                )
 
         return list(result.values())
 
