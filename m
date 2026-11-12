From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cudaPackages.cudnn-frontend: 1.32.2 -> 1.32.3
Date: Thu, 12 Nov 2026 15:06:42 +0000
Message-ID: <587227.patch.41788569d10b@nixpkgs.nixlore.dev>
In-Reply-To: <587227@nixpkgs.nixlore.dev>
References: <587227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587227/commits/41788569d10b9209f4d9e5cd886e32dcf84d9a61
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../cuda-modules/packages/cudnn-frontend/package.nix       | 4 ++--
 .../python-modules/nvidia-cudnn-frontend/default.nix       | 7 -------
 2 files changed, 2 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/cuda-modules/packages/cudnn-frontend/package.nix b/pkgs/development/cuda-modules/packages/cudnn-frontend/package.nix
index e0fb4a429c05..aa6e3edd0773 100644
--- a/pkgs/development/cuda-modules/packages/cudnn-frontend/package.nix
+++ b/pkgs/development/cuda-modules/packages/cudnn-frontend/package.nix
@@ -35,13 +35,13 @@ backendStdenv.mkDerivation (finalAttrs: {
   name = "${cudaNamePrefix}-${finalAttrs.pname}-${finalAttrs.version}";
 
   pname = "cudnn-frontend";
-  version = "1.32.2";
+  version = "1.32.3";
 
   src = fetchFromGitHub {
     owner = "NVIDIA";
     repo = "cudnn-frontend";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-EIGwOwgDzuDKzt1W3O7RzUfbx/bVch9SvRv4nvFmbDY=";
+    hash = "sha256-12+DT85Kknn/WScLMD6U3ldZs+l5UoGnR1xusWT/Mrc=";
   };
 
   # nlohmann_json should be the only vendored dependency.
diff --git a/pkgs/development/python-modules/nvidia-cudnn-frontend/default.nix b/pkgs/development/python-modules/nvidia-cudnn-frontend/default.nix
index c589ba0bfd3d..89a9c71220fc 100644
--- a/pkgs/development/python-modules/nvidia-cudnn-frontend/default.nix
+++ b/pkgs/development/python-modules/nvidia-cudnn-frontend/default.nix
@@ -64,13 +64,6 @@ buildPythonPackage.override { stdenv = cudaPackages.backendStdenv; } (finalAttrs
         --replace-fail \
           'os.path.join(sysconfig.get_path("purelib"), "nvidia/cudnn/lib/libcudnn.so.*[0-9]")' \
           '"${lib.getLib cudaPackages.cudnn}/lib/libcudnn.so"'
-    ''
-    # Upstream's v1.32.1 tag was cut from develop and still reports 1.33.0
-    + ''
-      substituteInPlace python/cudnn/__init__.py \
-        --replace-fail \
-          '__version__ = "1.33.0"' \
-          '__version__ = "${finalAttrs.version}"'
     '';
 
   build-system = [
