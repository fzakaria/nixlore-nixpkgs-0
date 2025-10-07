From: "Samuel Meenzen" <samuel@meenzen.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fw-ectool: fix build
Date: Tue, 07 Oct 2025 14:05:27 +0000
Message-ID: <449515.patch.44c83268737a@nixpkgs.nixlore.dev>
In-Reply-To: <449515@nixpkgs.nixlore.dev>
References: <449515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449515/commits/44c83268737aae41ae86ff8ddde0c340e0bb44eb
X-GitHub-Login: meenzen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fw/fw-ectool/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/fw/fw-ectool/package.nix b/pkgs/by-name/fw/fw-ectool/package.nix
index bd1bc0bfea98..fd5bc5e87814 100644
--- a/pkgs/by-name/fw/fw-ectool/package.nix
+++ b/pkgs/by-name/fw/fw-ectool/package.nix
@@ -20,6 +20,12 @@ stdenv.mkDerivation {
     hash = "sha256-j0Z2Uo1LBXlHZVHPm4Xjx3LZaI6Qq0nSdViyC/CjWC8=";
   };
 
+  postPatch = ''
+    substituteInPlace CMakeLists.txt --replace-fail \
+      'cmake_minimum_required(VERSION 3.1)' \
+      'cmake_minimum_required(VERSION 4.0)'
+  '';
+
   nativeBuildInputs = [
     cmake
     pkg-config
