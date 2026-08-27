From: "Patrizio Bekerle" <patrizio@bekerle.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] voxtype: migrate variants to by-name
Date: Thu, 27 Aug 2026 19:25:46 +0000
Message-ID: <557139.patch.59ac9c471d9d@nixpkgs.nixlore.dev>
In-Reply-To: <557139@nixpkgs.nixlore.dev>
References: <557139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557139/commits/59ac9c471d9d5f3cdab99ac3602fa0dafc49e9b2
X-GitHub-Login: pbek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Patrizio Bekerle <patrizio@bekerle.com>
---
 pkgs/by-name/vo/voxtype-onnx/package.nix   | 6 ++++++
 pkgs/by-name/vo/voxtype-vulkan/package.nix | 6 ++++++
 pkgs/top-level/all-packages.nix            | 3 ---
 3 files changed, 12 insertions(+), 3 deletions(-)
 create mode 100644 pkgs/by-name/vo/voxtype-onnx/package.nix
 create mode 100644 pkgs/by-name/vo/voxtype-vulkan/package.nix

diff --git a/pkgs/by-name/vo/voxtype-onnx/package.nix b/pkgs/by-name/vo/voxtype-onnx/package.nix
new file mode 100644
index 000000000000..5cf6ffa685bb
--- /dev/null
+++ b/pkgs/by-name/vo/voxtype-onnx/package.nix
@@ -0,0 +1,6 @@
+{
+  voxtype,
+  ...
+}@args:
+
+voxtype.override ({ onnxSupport = true; } // removeAttrs args [ "voxtype" ])
diff --git a/pkgs/by-name/vo/voxtype-vulkan/package.nix b/pkgs/by-name/vo/voxtype-vulkan/package.nix
new file mode 100644
index 000000000000..64ab2ff286bf
--- /dev/null
+++ b/pkgs/by-name/vo/voxtype-vulkan/package.nix
@@ -0,0 +1,6 @@
+{
+  voxtype,
+  ...
+}@args:
+
+voxtype.override ({ vulkanSupport = true; } // removeAttrs args [ "voxtype" ])
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 8511450f7d1d..2a36bd38fe63 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2940,9 +2940,6 @@ with pkgs;
   vimpager = callPackage ../tools/misc/vimpager { };
   vimpager-latest = callPackage ../tools/misc/vimpager/latest.nix { };
 
-  voxtype-vulkan = callPackage ../by-name/vo/voxtype/package.nix { vulkanSupport = true; };
-  voxtype-onnx = callPackage ../by-name/vo/voxtype/package.nix { onnxSupport = true; };
-
   openconnectPackages = {
     inherit openconnect openconnect_openssl;
   };
