From: "Yureka" <yureka@cyberchaos.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/31] electron: update.py: fetch missing-hashes
Date: Wed, 06 May 2026 10:42:33 +0000
Message-ID: <517263.patch.5de6a24a66da@nixpkgs.nixlore.dev>
In-Reply-To: <517263@nixpkgs.nixlore.dev>
References: <517263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517263/commits/5de6a24a66daf0445d3b7bc86390d527cc011de0
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: teutat3s <10206665+teutat3s@users.noreply.github.com>
---
 pkgs/development/tools/electron/common.nix | 13 +++++++-
 pkgs/development/tools/electron/info.json  |  4 ++-
 pkgs/development/tools/electron/update.py  | 38 ++++++++++++++++++----
 3 files changed, 47 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/tools/electron/common.nix b/pkgs/development/tools/electron/common.nix
index 7d8ca0b388de..da16e1b9bdde 100644
--- a/pkgs/development/tools/electron/common.nix
+++ b/pkgs/development/tools/electron/common.nix
@@ -11,6 +11,7 @@
   npmHooks,
   yarn-berry_4,
   unzip,
+  writers,
 
   libnotify,
   libpulseaudio,
@@ -68,10 +69,20 @@ in
 
   npmRoot = "third_party/node";
 
+  missingHashes =
+    if (info.electron_yarn_data ? "missing_hashes") then
+      writers.writeJSON "missing-hashes.json" info.electron_yarn_data.missing_hashes
+    else
+      null;
   yarnOfflineCache = yarn-berry.fetchYarnBerryDeps {
     src = gclientDeps."src/electron".path;
     patches = [ yarnPatch ];
-    hash = info.electron_yarn_hash;
+    hash = info.electron_yarn_data.hash;
+    missingHashes =
+      if (info.electron_yarn_data ? "missing_hashes") then
+        writers.writeJSON "missing-hashes.json" info.electron_yarn_data.missing_hashes
+      else
+        null;
   };
 
   dontYarnBerryInstallDeps = true; # we'll run the hook manually
diff --git a/pkgs/development/tools/electron/info.json b/pkgs/development/tools/electron/info.json
index aed6778fc263..cd17ba7be963 100644
--- a/pkgs/development/tools/electron/info.json
+++ b/pkgs/development/tools/electron/info.json
@@ -1342,7 +1342,9 @@
                 "fetcher": "fetchFromGitiles"
             }
         },
-        "electron_yarn_hash": "sha256-ZaVee6smW2Gf4tkC1xTTl4a4fBDXaeT7Mtt7del6l8o=",
+        "electron_yarn_data": {
+          "hash": "sha256-ouqZAfaDG1wnKpwyCTF0H25HYd3Klftq7dQrOvSQiQA="
+        },
         "modules": "140",
         "node": "22.22.1",
         "version": "39.8.10"
diff --git a/pkgs/development/tools/electron/update.py b/pkgs/development/tools/electron/update.py
index ed97795fdbbb..83f2ea787d04 100755
--- a/pkgs/development/tools/electron/update.py
+++ b/pkgs/development/tools/electron/update.py
@@ -113,17 +113,38 @@ def get_chromium_gn_source(chromium_tag: str) -> dict:
         }
     }
 
+
 @memory.cache
-def get_electron_yarn_hash(electron_tag: str) -> str:
+def get_electron_yarn_data(electron_tag: str) -> dict:
     print(f"yarn-berry-fetcher prefetch", file=sys.stderr)
     with tempfile.TemporaryDirectory() as tmp_dir:
+        print(f"Patching yarn.lock for yarn 4.14 support", file=sys.stderr)
+        yarn_lock_file=get_electron_file(electron_tag, "yarn.lock")
+        patched_yarn_lock_file=yarn_lock_file.replace('version: 8', 'version: 9', count=1)
         with open(tmp_dir + "/yarn.lock", "w") as f:
-            f.write(get_electron_file(electron_tag, "yarn.lock"))
-        return (
-            subprocess.check_output(["yarn-berry-fetcher", "prefetch", tmp_dir + "/yarn.lock"])
+            f.write(patched_yarn_lock_file)
+        missing_hashes_str = (
+            subprocess.check_output(
+                ["yarn-berry-fetcher", "missing-hashes", tmp_dir + "/yarn.lock"]
+            )
             .decode("utf-8")
-            .strip()
         )
+        missing_hashes = json.loads(missing_hashes_str)
+        cmd = ["yarn-berry-fetcher", "prefetch", tmp_dir + "/yarn.lock"]
+        if missing_hashes:
+            with open(tmp_dir + "/missing-hashes.json", "w") as f:
+                f.write(missing_hashes_str)
+            cmd.append(tmp_dir + "/missing-hashes.json")
+        hash = subprocess.check_output(cmd).decode("utf-8").strip()
+
+        data = {
+            "hash": hash,
+        }
+        if missing_hashes:
+            data["missing_hashes"] = missing_hashes
+
+        return data
+
 
 @memory.cache
 def get_chromium_npm_hash(chromium_tag: str) -> str:
@@ -143,7 +164,12 @@ def get_chromium_npm_hash(chromium_tag: str) -> str:
 def get_update(major_version: str, m: str, gclient_data: any) -> Tuple[str, dict]:
 
     tasks = []
-    a = lambda: (("electron_yarn_hash", get_electron_yarn_hash(gclient_data["src/electron"]["args"]["tag"])))
+    a = lambda: (
+        (
+            "electron_yarn_data",
+            get_electron_yarn_data(gclient_data["src/electron"]["args"]["tag"]),
+        )
+    )
     tasks.append(delayed(a)())
     a = lambda: (
         (
