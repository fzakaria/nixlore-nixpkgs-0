From: "beeb" <703631+beeb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] replace-workspace-values.py: format
Date: Tue, 02 Sep 2025 09:58:57 +0000
Message-ID: <439487.patch.cb280b66dbf7@nixpkgs.nixlore.dev>
In-Reply-To: <439487@nixpkgs.nixlore.dev>
References: <439487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439487/commits/cb280b66dbf74ff6641fa5930f4dde28e7255071
X-GitHub-Login: beeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../build-support/rust/replace-workspace-values.py | 14 ++++++++------
 1 file changed, 8 insertions(+), 6 deletions(-)

diff --git a/pkgs/build-support/rust/replace-workspace-values.py b/pkgs/build-support/rust/replace-workspace-values.py
index 1130c67ced75..64fd7151d46c 100644
--- a/pkgs/build-support/rust/replace-workspace-values.py
+++ b/pkgs/build-support/rust/replace-workspace-values.py
@@ -44,17 +44,17 @@ def replace_key(
 
             final: dict[str, Any] = workspace_dep.copy()
 
-            merged_features = local_dep.pop("features", []) + workspace_dep.get("features", [])
+            merged_features = local_dep.pop("features", []) + workspace_dep.get(
+                "features", []
+            )
             if merged_features:
                 final["features"] = merged_features
 
             local_default_features = local_dep.pop(
-                "default-features",
-                local_dep.pop("default_features", None)
+                "default-features", local_dep.pop("default_features", None)
             )
             workspace_default_features = workspace_dep.get(
-                "default-features",
-                workspace_dep.get("default_features")
+                "default-features", workspace_dep.get("default_features")
             )
 
             if not workspace_default_features and local_default_features:
@@ -68,7 +68,9 @@ def replace_key(
                 final["package"] = local_dep.pop("package")
 
             if local_dep:
-                raise Exception(f"Unhandled keys in inherited dependency {key}: {local_dep}")
+                raise Exception(
+                    f"Unhandled keys in inherited dependency {key}: {local_dep}"
+                )
 
             table[key] = final
         elif section == "package":
