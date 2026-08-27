From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] comfyui: 0.33.3 -> 0.34.1
Date: Thu, 27 Aug 2026 22:28:37 +0000
Message-ID: <557187.patch.05e330415539@nixpkgs.nixlore.dev>
In-Reply-To: <557187@nixpkgs.nixlore.dev>
References: <557187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557187/commits/05e3304155398c7834f14e8de927de9b4fb7b0ce
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/comfyui/package.nix              |  4 ++--
 .../co/comfyui/use-writable-runtime-paths.patch  | 16 ++++++++--------
 2 files changed, 10 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/co/comfyui/package.nix b/pkgs/by-name/co/comfyui/package.nix
index 794438a3465e..612513421f34 100644
--- a/pkgs/by-name/co/comfyui/package.nix
+++ b/pkgs/by-name/co/comfyui/package.nix
@@ -74,7 +74,7 @@ let
 in
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "comfyui";
-  version = "0.33.3";
+  version = "0.34.1";
 
   strictDeps = true;
   __structuredAttrs = true;
@@ -83,7 +83,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     owner = "Comfy-Org";
     repo = "ComfyUI";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-c3a5xBKusx3Xk26U421JrK9tqb27XTq7I9HBiNHP1/0=";
+    hash = "sha256-ep0ghTptdzn82a5Mwwgzu4Ka7v7PrNBb3pAWqrykdcM=";
   };
 
   nativeBuildInputs = [ makeBinaryWrapper ];
diff --git a/pkgs/by-name/co/comfyui/use-writable-runtime-paths.patch b/pkgs/by-name/co/comfyui/use-writable-runtime-paths.patch
index f264e7e32e3d..f213d874f542 100644
--- a/pkgs/by-name/co/comfyui/use-writable-runtime-paths.patch
+++ b/pkgs/by-name/co/comfyui/use-writable-runtime-paths.patch
@@ -1,8 +1,8 @@
 diff --git a/comfy/cli_args.py b/comfy/cli_args.py
-index 4bef096..30f8920 100644
+index d02b92d0..8543b2be 100644
 --- a/comfy/cli_args.py
 +++ b/comfy/cli_args.py
-@@ -42,7 +42,15 @@ parser.add_argument("--tls-certfile", type=str, help="Path to TLS (SSL) certific
+@@ -67,7 +67,15 @@ def get_file_log_outputs(outputs):
  parser.add_argument("--enable-cors-header", type=str, default=None, metavar="ORIGIN", nargs="?", const="*", help="Enable CORS (Cross-Origin Resource Sharing) with optional origin or allow all with default '*'.")
  parser.add_argument("--max-upload-size", type=float, default=100, help="Set the maximum upload size in MB.")
  
@@ -19,7 +19,7 @@ index 4bef096..30f8920 100644
  parser.add_argument("--extra-model-paths-config", type=str, default=None, metavar="PATH", nargs='+', action='append', help="Load one or more extra_model_paths.yaml files.")
  parser.add_argument("--output-directory", type=str, default=None, help="Set the ComfyUI output directory. Overrides --base-directory.")
  parser.add_argument("--temp-directory", type=str, default=None, help="Set the ComfyUI temp directory (default is in the ComfyUI directory). Overrides --base-directory.")
-@@ -235,9 +243,7 @@ parser.add_argument(
+@@ -265,9 +273,7 @@ def is_valid_directory(path: str) -> str:
      help="Set the base URL for the ComfyUI API.  (default: https://api.comfy.org)",
  )
  
@@ -27,14 +27,14 @@ index 4bef096..30f8920 100644
 -    os.path.join(os.path.dirname(__file__), "..", "user", "comfyui.db")
 -)
 +database_default_path = os.path.join(comfyui_data_home, "user", "comfyui.db")
- parser.add_argument("--database-url", type=str, default=f"sqlite:///{database_default_path}", help="Specify the database URL, e.g. for an in-memory database you can use 'sqlite:///:memory:'.")
+ parser.add_argument("--database-url", type=str, default=None, help="Specify the database URL, e.g. for an in-memory database you can use 'sqlite:///:memory:'. Defaults to 'comfyui.db' in the effective user directory.")
  parser.add_argument("--enable-assets", action="store_true", help="Enable the assets system (API routes, database synchronization, and background scanning).")
  parser.add_argument("--enable-asset-hashing", action="store_true", help="Compute blake3 content hashes when scanning assets. Hashing enables future asset-portability features (deduplication, cross-machine model resolution) but adds startup cost and per-output cost on large models directories. Off by default; enable to opt in.")
 diff --git a/folder_paths.py b/folder_paths.py
-index 7304e1b..32a66c9 100644
+index 6723e52c..c079e2b4 100644
 --- a/folder_paths.py
 +++ b/folder_paths.py
-@@ -38,7 +38,8 @@ folder_names_and_paths["upscale_models"] = ([os.path.join(models_dir, "upscale_m
+@@ -42,7 +42,8 @@
  
  folder_names_and_paths["latent_upscale_models"] = ([os.path.join(models_dir, "latent_upscale_models")], supported_pt_extensions)
  
@@ -42,9 +42,9 @@ index 7304e1b..32a66c9 100644
 +custom_nodes_directory = os.path.join(base_path, "custom_nodes")
 +folder_names_and_paths["custom_nodes"] = ([custom_nodes_directory], set())
  
- folder_names_and_paths["hypernetworks"] = ([os.path.join(models_dir, "hypernetworks")], supported_pt_extensions)
+ folder_names_and_paths["datasets"] = ([os.path.join(base_path, "datasets")], set())
  
-@@ -107,11 +108,12 @@ def map_legacy(folder_name: str) -> str:
+@@ -113,11 +114,12 @@ def map_legacy(folder_name: str) -> str:
                "clip": "text_encoders"}
      return legacy.get(folder_name, folder_name)
  
