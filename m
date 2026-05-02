From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] tinygltf: export json
Date: Sat, 02 May 2026 09:26:33 +0000
Message-ID: <515799.patch.2f4508aa44fc@nixpkgs.nixlore.dev>
In-Reply-To: <515799@nixpkgs.nixlore.dev>
References: <515799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515799/commits/2f4508aa44fc6aaf3acb354d8a7add2e83ddab6a
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ti/tinygltf/package.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/by-name/ti/tinygltf/package.nix b/pkgs/by-name/ti/tinygltf/package.nix
index 88d611cc9c24..dedff6b5e4e3 100644
--- a/pkgs/by-name/ti/tinygltf/package.nix
+++ b/pkgs/by-name/ti/tinygltf/package.nix
@@ -3,6 +3,7 @@
 
   stdenv,
   fetchFromGitHub,
+  fetchpatch2,
   nix-update-script,
 
   # nativeBuildInputs
@@ -24,6 +25,15 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-qs/7O/nPXpMbn31smMfdd3V9zRbyhAnDyjZwlduseKU=";
   };
 
+  patches = [
+    # ref. https://github.com/syoyo/tinygltf/pull/552
+    (fetchpatch2 {
+      name = "cmake-export-nlohmann_json-dependency.patch";
+      url = "https://github.com/nim65s/tinygltf/commit/12aec65d78b6b135b2bbd17290a99f608bf5ebd5.patch?full_index=1";
+      hash = "sha256-jN/P6FIlOiOx+UIWcpNbPIUILtKCFm7QSU8r5XcEFy4=";
+    })
+  ];
+
   nativeBuildInputs = [
     cmake
   ];
