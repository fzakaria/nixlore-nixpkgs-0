From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] nixpkgs-plugin-update: keep current plugins on fetch failure
Date: Tue, 26 May 2026 16:19:54 +0000
Message-ID: <524502.patch.9d5face41c36@nixpkgs.nixlore.dev>
In-Reply-To: <524502@nixpkgs.nixlore.dev>
References: <524502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524502/commits/9d5face41c3611acfea5694ff9af15dc6cef8ec5
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Warn and reuse existing plugin data when fetch fails, so one transient failure
does not drop entries from generated output.
---
 .../src/nixpkgs_plugin_update/__init__.py            | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/nixpkgs-plugin-update/nixpkgs-plugin-update/src/nixpkgs_plugin_update/__init__.py b/pkgs/development/python-modules/nixpkgs-plugin-update/nixpkgs-plugin-update/src/nixpkgs_plugin_update/__init__.py
index 4b205624417d..612fa0823bdf 100644
--- a/pkgs/development/python-modules/nixpkgs-plugin-update/nixpkgs-plugin-update/src/nixpkgs_plugin_update/__init__.py
+++ b/pkgs/development/python-modules/nixpkgs-plugin-update/nixpkgs-plugin-update/src/nixpkgs_plugin_update/__init__.py
@@ -974,9 +974,7 @@ class Editor:
                 cache.store()
 
             print(f"{len(results)} of {len(current_plugins)} were checked")
-            # Do only partial update of out file
-            if len(results) != len(current_plugins):
-                results = self.merge_results(current_plugins, results)
+            results = self.merge_results(current_plugins, results)
             plugins, redirects = check_results(results)
 
             # Track version changes for commit message generation
@@ -1016,9 +1014,11 @@ class Editor:
             if isinstance(plugin, Plugin) and hasattr(plugin, "normalized_name"):
                 result[plugin.normalized_name] = (plugin_desc, plugin, redirect)
             elif isinstance(plugin, Exception):
-                # For exceptions, we can't determine the normalized_name
-                # Just log the error and continue
-                log.error(f"Error fetching plugin {plugin_desc.name}: {plugin!r}")
+                log.warning(
+                    "Keeping current plugin data after error fetching %s: %r",
+                    plugin_desc.name,
+                    plugin,
+                )
             else:
                 # For unexpected types, log the issue
                 log.error(
