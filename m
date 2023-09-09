From: "Isidor Zeuner" <nix@quidecco.pl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] obj2voxel: init at 1.3.4
Date: Sat, 09 Sep 2023 21:47:09 +0000
Message-ID: <254299.patch.ad3ba37b20ae@nixpkgs.nixlore.dev>
In-Reply-To: <254299@nixpkgs.nixlore.dev>
References: <254299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254299/commits/ad3ba37b20aed320206a63bc7490f0b8105240e1
X-GitHub-Login: zeuner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../obj2voxel/1.3.4-fix-type-mismatch.patch   | 13 ++++
 pkgs/by-name/ob/obj2voxel/package.nix         | 74 +++++++++++++++++++
 2 files changed, 87 insertions(+)
 create mode 100644 pkgs/by-name/ob/obj2voxel/1.3.4-fix-type-mismatch.patch
 create mode 100644 pkgs/by-name/ob/obj2voxel/package.nix

diff --git a/pkgs/by-name/ob/obj2voxel/1.3.4-fix-type-mismatch.patch b/pkgs/by-name/ob/obj2voxel/1.3.4-fix-type-mismatch.patch
new file mode 100644
index 000000000000..eb5bedf40889
--- /dev/null
+++ b/pkgs/by-name/ob/obj2voxel/1.3.4-fix-type-mismatch.patch
@@ -0,0 +1,13 @@
+diff -Naurd x/voxelio/src/stream.cpp y/voxelio/src/stream.cpp
+--- x/voxelio/src/stream.cpp	2023-09-11 07:50:51.522074934 +0000
++++ y/voxelio/src/stream.cpp	2023-09-11 08:02:19.105142327 +0000
+@@ -117,7 +117,8 @@
+         return;
+     }
+ 
+-    size_t overwriteLength = std::min(size() - pos, length);
++    size_t const remaining = size() - pos;
++    size_t overwriteLength = std::min(remaining, length);
+     size_t pushLength = length - overwriteLength;
+ 
+     auto overwriteTarget = static_cast<std::vector<u8> *>(sink)->begin() + static_cast<ptrdiff_t>(pos);
diff --git a/pkgs/by-name/ob/obj2voxel/package.nix b/pkgs/by-name/ob/obj2voxel/package.nix
new file mode 100644
index 000000000000..41ce4f9541b1
--- /dev/null
+++ b/pkgs/by-name/ob/obj2voxel/package.nix
@@ -0,0 +1,74 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, fetchpatch
+, cmake
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "obj2voxel";
+  version = "1.3.4";
+
+  src = (
+    fetchFromGitHub {
+      owner = "Eisenwave";
+      repo = "obj2voxel";
+      rev = "v${finalAttrs.version}";
+      fetchSubmodules = true;
+      hash = "sha256-FkGQjYm15le1Na+2U1TgK4nNOZNs5bME5J87pjVFpDs=";
+    }
+  ).overrideAttrs (
+    # prompted by https://github.com/Eisenwave/obj2voxel/pull/9
+    _: {
+      GIT_CONFIG_KEY_0 = "url.https://github.com/.insteadOf";
+      GIT_CONFIG_VALUE_0 = "git@github.com:";
+      GIT_CONFIG_COUNT = 1;
+    }
+  );
+
+  patches = [
+    # pull missing definitions (https://github.com/Eisenwave/voxel-io/pull/3)
+    (
+      fetchpatch {
+        name = "add-std-includes.patch";
+        url = "https://github.com/Eisenwave/voxel-io/compare/d902568de2d4afda254e533a5ee9e4ad5fe7d2be...2f800f6aca8acd0cc18f9625b411c6dc2956f2ea.patch";
+        hash = "sha256-2JeFBx0Ds++BplWXuxOo4KOAW6gXCT/kFI74i0M0ROM=";
+        stripLen = 1;
+        extraPrefix = "voxelio/";
+      }
+    )
+    # fix build on aarch64-darwin (https://github.com/Eisenwave/voxel-io/pull/4)
+    (
+      fetchpatch {
+        name = "fix-aarch64-darwin-type-mismatch.patch";
+        url = "https://github.com/Eisenwave/voxel-io/compare/d902568de2d4afda254e533a5ee9e4ad5fe7d2be...669ac7e9c640fa92bc1989cc7811afbed9bbd8b8.patch";
+        hash = "sha256-AuvjpTGBLKN0f47IoxIDkV32g9A/4RbvGBo3ToGiH/w=";
+        stripLen = 1;
+        extraPrefix = "voxelio/";
+      }
+    )
+    # already fixed in upstream git head
+    ./1.3.4-fix-type-mismatch.patch
+  ];
+
+  postPatch = ''
+    echo 'install(TARGETS obj2voxel-cli DESTINATION ''${CMAKE_INSTALL_PREFIX}/bin)' >> CMakeLists.txt
+  '';
+
+  cmakeFlags = [
+    "-DBUILD_SHARED_LIBS=${if stdenv.targetPlatform.isStatic then "OFF" else "ON"}"
+  ];
+
+  strictDeps = true;
+
+  nativeBuildInputs = [ cmake ];
+
+  meta = with lib; {
+    description = "Convert OBJ and STL files to voxels, with support for textures";
+    mainProgram = "obj2voxel";
+    homepage = "https://github.com/Eisenwave/obj2voxel";
+    license = licenses.mit;
+    platforms = platforms.unix;
+    maintainers = [ maintainers.gm6k ];
+  };
+})
