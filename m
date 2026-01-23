From: =?utf-8?b?TWFyY28gIkNhcHlwYXJhIiBLw7ZwY2tl?= <hello@capypara.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] jetbrains.*-oss: switch to using version tags instead of build number tags
Date: Fri, 23 Jan 2026 11:12:01 +0000
Message-ID: <483035.patch.4e7848b1fbe2@nixpkgs.nixlore.dev>
In-Reply-To: <483035@nixpkgs.nixlore.dev>
References: <483035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483035/commits/4e7848b1fbe2c935d4f3147f243d6ce0155c17e8
X-GitHub-Login: theCapypara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/jetbrains/source/build.nix             |  4 ++--
 .../updater/jetbrains_nix_updater/update_src.py    | 14 ++++++--------
 2 files changed, 8 insertions(+), 10 deletions(-)

diff --git a/pkgs/applications/editors/jetbrains/source/build.nix b/pkgs/applications/editors/jetbrains/source/build.nix
index 2359ad1dc47b..8c3094c302a6 100644
--- a/pkgs/applications/editors/jetbrains/source/build.nix
+++ b/pkgs/applications/editors/jetbrains/source/build.nix
@@ -50,14 +50,14 @@ let
   ideaSrc = fetchFromGitHub {
     owner = "jetbrains";
     repo = "intellij-community";
-    rev = "${buildType}/${buildNumber}";
+    rev = "${buildType}/${version}";
     hash = ideaHash;
   };
 
   androidSrc = fetchFromGitHub {
     owner = "jetbrains";
     repo = "android";
-    rev = "${buildType}/${buildNumber}";
+    rev = "${buildType}/${version}";
     hash = androidHash;
   };
 
diff --git a/pkgs/applications/editors/jetbrains/updater/jetbrains_nix_updater/update_src.py b/pkgs/applications/editors/jetbrains/updater/jetbrains_nix_updater/update_src.py
index 54cb9249bee4..3c2f38d6df63 100644
--- a/pkgs/applications/editors/jetbrains/updater/jetbrains_nix_updater/update_src.py
+++ b/pkgs/applications/editors/jetbrains/updater/jetbrains_nix_updater/update_src.py
@@ -70,7 +70,7 @@ def requested_kotlinc_version(root_path: Path) -> str:
         return version
 
 
-def prefetch_intellij_community(variant: str, build_number: str) -> tuple[str, Path]:
+def prefetch_intellij_community(variant: str, version: str) -> tuple[str, Path]:
     print("[*] Prefetching IntelliJ community source code...")
     prefetch = run_command(
         [
@@ -81,7 +81,7 @@ def prefetch_intellij_community(variant: str, build_number: str) -> tuple[str, P
             "source",
             "--type",
             "sha256",
-            f"https://github.com/jetbrains/intellij-community/archive/{variant}/{build_number}.tar.gz",
+            f"https://github.com/jetbrains/intellij-community/archive/{variant}/{version}.tar.gz",
         ]
     )
     parts = prefetch.split()
@@ -92,7 +92,7 @@ def prefetch_intellij_community(variant: str, build_number: str) -> tuple[str, P
     return (hash, Path(out_path))
 
 
-def prefetch_android(variant: str, build_number: str) -> str:
+def prefetch_android(variant: str, version: str) -> str:
     print("[*] Prefetching Android plugin source code...")
     prefetch = run_command(
         [
@@ -102,7 +102,7 @@ def prefetch_android(variant: str, build_number: str) -> str:
             "source",
             "--type",
             "sha256",
-            f"https://github.com/jetbrains/android/archive/{variant}/{build_number}.tar.gz",
+            f"https://github.com/jetbrains/android/archive/{variant}/{version}.tar.gz",
         ]
     )
     return convert_hash_to_sri(prefetch)
@@ -151,10 +151,8 @@ def maven_out_path(jb_root: Path, name: str) -> Path:
 
 def run_src_update(ide: Ide, info: VersionInfo, config: UpdaterConfig):
     variant = ide.name.removesuffix("-oss")
-    intellij_hash, intellij_outpath = prefetch_intellij_community(
-        variant, info.build_number
-    )
-    android_hash = prefetch_android(variant, info.build_number)
+    intellij_hash, intellij_outpath = prefetch_intellij_community(variant, info.version)
+    android_hash = prefetch_android(variant, info.version)
     jps_hash = generate_jps_hash(config, intellij_outpath)
     restarter_hash = generate_restarter_hash(config, intellij_outpath)
     repositories = jar_repositories(intellij_outpath)
