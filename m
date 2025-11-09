From: "Shogo Takata" <shogo-takata@st.go.tuat.ac.jp>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linuxPackages_latest.rust-out-of-tree-module: 0-unstable-2024-05-06 -> 0-unstable-2025-03-10
Date: Sun, 09 Nov 2025 18:56:06 +0000
Message-ID: <460119.patch.96f0b8417fbf@nixpkgs.nixlore.dev>
In-Reply-To: <460119@nixpkgs.nixlore.dev>
References: <460119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460119/commits/96f0b8417fbf04dcb1b486b01b579f242678ab64
X-GitHub-Login: pineapplehunter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Rust-for-linux/rust-out-of-tree-module/compare/9872947486bb8f60b0d11db15d546a3d06156ec5...df508ea156314fe281cdaded07bcf89d22c3373a
---
 .../os-specific/linux/rust-out-of-tree-module/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/os-specific/linux/rust-out-of-tree-module/default.nix b/pkgs/os-specific/linux/rust-out-of-tree-module/default.nix
index 5f0d646e3f27..72e9a4f75f67 100644
--- a/pkgs/os-specific/linux/rust-out-of-tree-module/default.nix
+++ b/pkgs/os-specific/linux/rust-out-of-tree-module/default.nix
@@ -7,14 +7,14 @@
 }:
 kernel.stdenv.mkDerivation {
   pname = "rust-out-of-tree-module";
-  version = "0-unstable-2024-05-06";
+  version = "0-unstable-2025-03-10";
 
   src = fetchFromGitHub {
     owner = "Rust-for-linux";
     repo = "rust-out-of-tree-module";
 
-    rev = "9872947486bb8f60b0d11db15d546a3d06156ec5";
-    hash = "sha256-TzCySY7uQac98dU+Nu5dC4Usm7oG0iIdZZmZgAOpni4=";
+    rev = "df508ea156314fe281cdaded07bcf89d22c3373a";
+    hash = "sha256-pPK+bvtYOKQDllsK2IzhgaNZzdawbIoK20rLU/olHow=";
   };
 
   nativeBuildInputs = kernel.moduleBuildDependencies;
@@ -28,7 +28,7 @@ kernel.stdenv.mkDerivation {
   passthru.updateScript = unstableGitUpdater { };
 
   meta = {
-    broken = !kernel.withRust;
+    broken = kernel.kernelOlder "6.17" || !kernel.withRust;
     description = "Basic template for an out-of-tree Linux kernel module written in Rust";
     homepage = "https://github.com/Rust-for-Linux/rust-out-of-tree-module";
     license = lib.licenses.gpl2Only;
