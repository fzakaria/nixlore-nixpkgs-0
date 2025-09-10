From: "06kellyjac" <dev@j-k.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/39] update comfy custom nodes
Date: Wed, 10 Sep 2025 17:58:26 +0000
Message-ID: <441841.patch.26eaf5b1145b@nixpkgs.nixlore.dev>
In-Reply-To: <441841@nixpkgs.nixlore.dev>
References: <441841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441841/commits/26eaf5b1145b214a75ea83dd7138658fa3dd53e9
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/comfyui/nodes/comfyui-gguf.nix | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/co/comfyui/nodes/comfyui-gguf.nix b/pkgs/by-name/co/comfyui/nodes/comfyui-gguf.nix
index f16ac9dbaa10..5f6c12b080cc 100644
--- a/pkgs/by-name/co/comfyui/nodes/comfyui-gguf.nix
+++ b/pkgs/by-name/co/comfyui/nodes/comfyui-gguf.nix
@@ -7,18 +7,22 @@
 
 mkComfyuiNode rec {
   pname = "comfyui-gguf";
-  version = "2.0.0-unstable-2025-09-14";
+  version = "2.0.0-unstable-2026-01-12";
 
   src = fetchFromGitHub {
     owner = "city96";
     repo = "ComfyUI-GGUF";
-    rev = "be2a08330d7ec232d684e50ab938870d7529471e";
-    hash = "sha256-NtpoLwlcMXeVCffZmQeHKDl9hM6gCBprdnhHblrWQ20=";
+    rev = "6ea2651e7df66d7585f6ffee804b20e92fb38b8a";
+    hash = "sha256-/ZwecgxTTMo9J1whdEJci8lEkOy/yP+UmjbpOAA3BvU=";
   };
 
   banditSkipChecks = [
     # LOW - some basic asserts for object types
     "B101"
+    # LOW - try_except_continue
+    "B112"
+    # LOW - hardcoded_password_string - several false positives
+    "B105"
   ];
 
   propagatedBuildInputs = [
