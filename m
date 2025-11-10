From: "Albert Larsan" <albertlarsan@albertlarsan.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xmrig-cuda{,-mo}: Fix build
Date: Mon, 10 Nov 2025 19:49:23 +0000
Message-ID: <460452.patch.d3dbcc03e34f@nixpkgs.nixlore.dev>
In-Reply-To: <460452@nixpkgs.nixlore.dev>
References: <460452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460452/commits/d3dbcc03e34fcba085cc91c3a688dbeb7dcfce26
X-GitHub-Login: albertlarsan68
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xm/xmrig-cuda-mo/package.nix | 4 ++++
 pkgs/by-name/xm/xmrig-cuda/package.nix    | 4 ++++
 2 files changed, 8 insertions(+)

diff --git a/pkgs/by-name/xm/xmrig-cuda-mo/package.nix b/pkgs/by-name/xm/xmrig-cuda-mo/package.nix
index 011937b7691b..8d9f6a688a4d 100644
--- a/pkgs/by-name/xm/xmrig-cuda-mo/package.nix
+++ b/pkgs/by-name/xm/xmrig-cuda-mo/package.nix
@@ -38,6 +38,10 @@ cudaPackages.backendStdenv.mkDerivation (finalAttrs: {
       --replace-fail 'float_as_int' '__float_as_int'
   '';
 
+  cmakeFlags = [
+    "-DLIBCUDA_LIBRARY_DIR=${lib.getLib cudaPackages.cuda_cudart}/lib/stubs/"
+  ];
+
   nativeBuildInputs = [
     autoAddDriverRunpath
     cmake
diff --git a/pkgs/by-name/xm/xmrig-cuda/package.nix b/pkgs/by-name/xm/xmrig-cuda/package.nix
index 70e3db8d5554..f08d2171dccb 100644
--- a/pkgs/by-name/xm/xmrig-cuda/package.nix
+++ b/pkgs/by-name/xm/xmrig-cuda/package.nix
@@ -34,6 +34,10 @@ cudaPackages.backendStdenv.mkDerivation (finalAttrs: {
       --replace-fail '-std=c++11' '-std=c++17'
   '';
 
+  cmakeFlags = [
+    "-DLIBCUDA_LIBRARY_DIR=${lib.getLib cudaPackages.cuda_cudart}/lib/stubs/"
+  ];
+
   nativeBuildInputs = [
     autoAddDriverRunpath
     cmake
