From: "hustlerone" <nine-ball@tutanota.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jetbrains: patch update_src.py so you can update oss IDE variants
Date: Fri, 25 Sep 2026 17:42:14 +0000
Message-ID: <566914.patch.d701ebd1867d@nixpkgs.nixlore.dev>
In-Reply-To: <566914@nixpkgs.nixlore.dev>
References: <566914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566914/commits/d701ebd1867d3d290db22e283c4314444d55ad6c
X-GitHub-Login: hustlerone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../jetbrains/updater/jetbrains_nix_updater/update_src.py      | 3 +++
 .../updater/jetbrains_nix_updater/update_src_maven.py          | 2 +-
 pkgs/applications/editors/jetbrains/updater/updateInfo.json    | 2 +-
 3 files changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/jetbrains/updater/jetbrains_nix_updater/update_src.py b/pkgs/applications/editors/jetbrains/updater/jetbrains_nix_updater/update_src.py
index 205f9d5d8c6d..65ae8571e46c 100644
--- a/pkgs/applications/editors/jetbrains/updater/jetbrains_nix_updater/update_src.py
+++ b/pkgs/applications/editors/jetbrains/updater/jetbrains_nix_updater/update_src.py
@@ -151,6 +151,9 @@ def generate_jps_hash(config: UpdaterConfig, root_path: Path) -> str:
 
 def run_src_update(ide: Ide, info: VersionInfo, config: UpdaterConfig) -> bool:
     variant = ide.name.removesuffix("-oss")
+    if variant.endswith("idea"):
+        variant = variant.removeprefix("intellij-")
+
     try:
         intellij_hash, intellij_outpath = prefetch_intellij_community(
             variant, info.version
diff --git a/pkgs/applications/editors/jetbrains/updater/jetbrains_nix_updater/update_src_maven.py b/pkgs/applications/editors/jetbrains/updater/jetbrains_nix_updater/update_src_maven.py
index 9213a0685068..f3dc4cfb748a 100644
--- a/pkgs/applications/editors/jetbrains/updater/jetbrains_nix_updater/update_src_maven.py
+++ b/pkgs/applications/editors/jetbrains/updater/jetbrains_nix_updater/update_src_maven.py
@@ -93,7 +93,7 @@ def get_maven_deps_for_ide(config: UpdaterConfig, ide: Ide) -> list[dict]:
                 "--out-link",
                 root_path,
                 "--attr",
-                f"jetbrains.{ide.name}.src.src",
+                f"{ide.name}.src.src",
             ],
             cwd=config.nixpkgs_root,
         )
diff --git a/pkgs/applications/editors/jetbrains/updater/updateInfo.json b/pkgs/applications/editors/jetbrains/updater/updateInfo.json
index 67c1d746eebc..13506a0efcc6 100644
--- a/pkgs/applications/editors/jetbrains/updater/updateInfo.json
+++ b/pkgs/applications/editors/jetbrains/updater/updateInfo.json
@@ -39,7 +39,7 @@
       "aarch64-darwin": "https://download.jetbrains.com/idea/ideaIU-{version}-aarch64.dmg"
     }
   },
-  "intellij-dea-oss": {
+  "intellij-idea-oss": {
     "channel": "IU-RELEASE-licensing-RELEASE",
     "urls": {}
   },
