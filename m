From: "Pavol Rusnak" <pavol@rusnak.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cudaPackages.cusparselt: 0.7.1 -> 0.8.0
Date: Sat, 23 Aug 2025 12:41:41 +0000
Message-ID: <436186.patch.5d84d6adae01@nixpkgs.nixlore.dev>
In-Reply-To: <436186@nixpkgs.nixlore.dev>
References: <436186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436186/commits/5d84d6adae01ecccd6b098b41741889f41b0a976
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../cuda-modules/cusparselt/extension.nix     |  2 +-
 .../cusparselt/manifests/feature_0.7.1.json   | 44 -------------------
 .../cusparselt/manifests/feature_0.8.0.json   | 44 +++++++++++++++++++
 .../cusparselt/manifests/redistrib_0.7.1.json | 35 ---------------
 .../cusparselt/manifests/redistrib_0.8.0.json | 35 +++++++++++++++
 5 files changed, 80 insertions(+), 80 deletions(-)
 delete mode 100644 pkgs/development/cuda-modules/cusparselt/manifests/feature_0.7.1.json
 create mode 100644 pkgs/development/cuda-modules/cusparselt/manifests/feature_0.8.0.json
 delete mode 100644 pkgs/development/cuda-modules/cusparselt/manifests/redistrib_0.7.1.json
 create mode 100644 pkgs/development/cuda-modules/cusparselt/manifests/redistrib_0.8.0.json

diff --git a/pkgs/development/cuda-modules/cusparselt/extension.nix b/pkgs/development/cuda-modules/cusparselt/extension.nix
index f53405e3d099..9f94b5697f34 100644
--- a/pkgs/development/cuda-modules/cusparselt/extension.nix
+++ b/pkgs/development/cuda-modules/cusparselt/extension.nix
@@ -17,7 +17,7 @@ let
   pname = "libcusparse_lt";
 
   cusparseltVersions = [
-    "0.7.1"
+    "0.8.0"
   ];
 
   # Manifests :: { redistrib, feature }
diff --git a/pkgs/development/cuda-modules/cusparselt/manifests/feature_0.7.1.json b/pkgs/development/cuda-modules/cusparselt/manifests/feature_0.7.1.json
deleted file mode 100644
index 0b368e22bb24..000000000000
--- a/pkgs/development/cuda-modules/cusparselt/manifests/feature_0.7.1.json
+++ /dev/null
@@ -1,44 +0,0 @@
-{
-  "libcusparse_lt": {
-    "linux-aarch64": {
-      "outputs": {
-        "bin": false,
-        "dev": true,
-        "doc": false,
-        "lib": true,
-        "sample": false,
-        "static": true
-      }
-    },
-    "linux-sbsa": {
-      "outputs": {
-        "bin": false,
-        "dev": true,
-        "doc": false,
-        "lib": true,
-        "sample": false,
-        "static": true
-      }
-    },
-    "linux-x86_64": {
-      "outputs": {
-        "bin": false,
-        "dev": true,
-        "doc": false,
-        "lib": true,
-        "sample": false,
-        "static": true
-      }
-    },
-    "windows-x86_64": {
-      "outputs": {
-        "bin": false,
-        "dev": true,
-        "doc": false,
-        "lib": false,
-        "sample": false,
-        "static": false
-      }
-    }
-  }
-}
diff --git a/pkgs/development/cuda-modules/cusparselt/manifests/feature_0.8.0.json b/pkgs/development/cuda-modules/cusparselt/manifests/feature_0.8.0.json
new file mode 100644
index 000000000000..223c9ea83c9e
--- /dev/null
+++ b/pkgs/development/cuda-modules/cusparselt/manifests/feature_0.8.0.json
@@ -0,0 +1,44 @@
+{
+  "libcusparse_lt": {
+    "linux-aarch64": {
+      "outputs": {
+        "bin": false,
+        "dev": true,
+        "doc": false,
+        "lib": true,
+        "sample": false,
+        "static": true
+      }
+    },
+    "linux-sbsa": {
+      "outputs": {
+        "bin": false,
+        "dev": true,
+        "doc": false,
+        "lib": true,
+        "sample": false,
+        "static": true
+      }
+    },
+    "linux-x86_64": {
+      "outputs": {
+        "bin": false,
+        "dev": true,
+        "doc": false,
+        "lib": true,
+        "sample": false,
+        "static": true
+      }
+    },
+    "windows-x86_64": {
+      "outputs": {
+        "bin": true,
+        "dev": true,
+        "doc": false,
+        "lib": false,
+        "sample": false,
+        "static": false
+      }
+    }
+  }
+}
diff --git a/pkgs/development/cuda-modules/cusparselt/manifests/redistrib_0.7.1.json b/pkgs/development/cuda-modules/cusparselt/manifests/redistrib_0.7.1.json
deleted file mode 100644
index b9609bd4532a..000000000000
--- a/pkgs/development/cuda-modules/cusparselt/manifests/redistrib_0.7.1.json
+++ /dev/null
@@ -1,35 +0,0 @@
-{
-    "release_date": "2025-02-25",
-    "release_label": "0.7.1",
-    "release_product": "cusparselt",
-    "libcusparse_lt": {
-        "name": "NVIDIA cuSPARSELt",
-        "license": "cuSPARSELt",
-        "license_path": "libcusparse_lt/LICENSE.txt",
-        "version": "0.7.1.0",
-        "linux-x86_64": {
-            "relative_path": "libcusparse_lt/linux-x86_64/libcusparse_lt-linux-x86_64-0.7.1.0-archive.tar.xz",
-            "sha256": "a0d885837887c73e466a31b4e86aaae2b7d0cc9c5de0d40921dbe2a15dbd6a88",
-            "md5": "b2e5f3c9b9d69e1e0b55b16de33fdc6e",
-            "size": "353151840"
-        },
-        "linux-sbsa": {
-            "relative_path": "libcusparse_lt/linux-sbsa/libcusparse_lt-linux-sbsa-0.7.1.0-archive.tar.xz",
-            "sha256": "4a131d0a54728e53ba536b50bb65380603456f1656e7df8ee52e285618a0b57c",
-            "md5": "612a712c7da6e801ee773687e99af87e",
-            "size": "352406784"
-        },
-        "windows-x86_64": {
-            "relative_path": "libcusparse_lt/windows-x86_64/libcusparse_lt-windows-x86_64-0.7.1.0-archive.zip",
-            "sha256": "004bcb1b700c24ca8d60a8ddd2124640f61138a6c29914d2afaa0bfa0d0e3cf2",
-            "md5": "a1d8df8dc8ff4b3bd0e859f992f8f392",
-            "size": "268594665"
-        },
-        "linux-aarch64": {
-            "relative_path": "libcusparse_lt/linux-aarch64/libcusparse_lt-linux-aarch64-0.7.1.0-archive.tar.xz",
-            "sha256": "d3b0a660fd552e0bd9a4491b15299d968674833483d5f164cfea35e70646136c",
-            "md5": "54e3f3b28c94118991ce54ec38f531fb",
-            "size": "5494380"
-        }
-    }
-}
diff --git a/pkgs/development/cuda-modules/cusparselt/manifests/redistrib_0.8.0.json b/pkgs/development/cuda-modules/cusparselt/manifests/redistrib_0.8.0.json
new file mode 100644
index 000000000000..cf58ad6082e4
--- /dev/null
+++ b/pkgs/development/cuda-modules/cusparselt/manifests/redistrib_0.8.0.json
@@ -0,0 +1,35 @@
+{
+    "release_date": "2025-08-13",
+    "release_label": "0.8.0",
+    "release_product": "cusparselt",
+    "libcusparse_lt": {
+        "name": "NVIDIA cuSPARSELt",
+        "license": "cuSPARSELt",
+        "license_path": "libcusparse_lt/LICENSE.txt",
+        "version": "0.8.0.4",
+        "linux-x86_64": {
+            "relative_path": "libcusparse_lt/linux-x86_64/libcusparse_lt-linux-x86_64-0.8.0.4_cuda12-archive.tar.xz",
+            "sha256": "483954591766bade877becef126d53908d5fef5d7468b503736af37388669c08",
+            "md5": "ae72ca08c060aec7dea2f83baefc326e",
+            "size": "316052724"
+        },
+        "linux-sbsa": {
+            "relative_path": "libcusparse_lt/linux-sbsa/libcusparse_lt-linux-sbsa-0.8.0.4_cuda12-archive.tar.xz",
+            "sha256": "b59e2f8ffd154b156b2d74ccd7cad7775385693bec8cb9562596060072c515f2",
+            "md5": "7dd2ed987eb625acf38fde2cbae61218",
+            "size": "315174492"
+        },
+        "windows-x86_64": {
+            "relative_path": "libcusparse_lt/windows-x86_64/libcusparse_lt-windows-x86_64-0.8.0.4_cuda12-archive.zip",
+            "sha256": "d2010d798336eb2df63bf54c5379e8f2f83f72fa21b4f1bf5c1168b541ae9599",
+            "md5": "864c4b57c0697100d9693eb9dc8bdb30",
+            "size": "222834893"
+        },
+        "linux-aarch64": {
+            "relative_path": "libcusparse_lt/linux-aarch64/libcusparse_lt-linux-aarch64-0.8.0.4_cuda12-archive.tar.xz",
+            "sha256": "cd644133d1db9baacf7585ae48e3b8edec507c3f6933e8ec980a8b7008d8399c",
+            "md5": "995d9193eeeeee95f0e43e16647e4f53",
+            "size": "127373580"
+        }
+    }
+}
