From: "Matt Sturgeon" <matt@sturgeon.me.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] jetbrains.updater: handle missing component in `kotlin_jps_plugin_info` & `requested_kotlinc_version`
Date: Sun, 11 Oct 2026 23:16:18 +0000
Message-ID: <573005.patch.7aa5660b3d03@nixpkgs.nixlore.dev>
In-Reply-To: <573005@nixpkgs.nixlore.dev>
References: <573005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573005/commits/7aa5660b3d031b0c4e58a1305cb1f9a78484088f
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Avoids implicit `return None` caught by typechecking.
---
 .../updater/jetbrains_nix_updater/update_src.py        | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/applications/editors/jetbrains/updater/jetbrains_nix_updater/update_src.py b/pkgs/applications/editors/jetbrains/updater/jetbrains_nix_updater/update_src.py
index 97a788e17be8..fe6b3e056054 100644
--- a/pkgs/applications/editors/jetbrains/updater/jetbrains_nix_updater/update_src.py
+++ b/pkgs/applications/editors/jetbrains/updater/jetbrains_nix_updater/update_src.py
@@ -21,6 +21,10 @@ from jetbrains_nix_updater.util import (
 )
 
 
+class InvalidMetadataException(Exception):
+    "raised when required metadata is invalid or malformed."
+
+
 def jar_repositories(root_path: Path) -> list[str]:
     repositories = []
     with open(root_path / ".idea" / "jarRepositories.xml") as f:
@@ -65,6 +69,9 @@ def kotlin_jps_plugin_info(root_path: Path) -> tuple[str, str]:
         )
 
         return (version, convert_hash_to_sri(prefetch))
+    raise InvalidMetadataException(
+        "No KotlinJpsPluginSettings component in kotlinc.xml"
+    )
 
 
 def requested_kotlinc_version(root_path: Path) -> str:
@@ -79,6 +86,9 @@ def requested_kotlinc_version(root_path: Path) -> str:
         version = option["@value"]
 
         return version
+    raise InvalidMetadataException(
+        "No KotlinJpsPluginSettings component in kotlinc.xml"
+    )
 
 
 def prefetch_intellij_community(variant: str, version: str) -> tuple[str, Path]:
