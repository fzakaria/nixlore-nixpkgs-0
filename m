From: "misuzu" <bakalolka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hydra-builder: fix cross-compilation
Date: Sun, 29 Nov 2026 15:24:18 +0000
Message-ID: <595083.patch.9a0de840edc6@nixpkgs.nixlore.dev>
In-Reply-To: <595083@nixpkgs.nixlore.dev>
References: <595083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595083/commits/9a0de840edc61137defe178f17352d61175eaa3d
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit ce443fed36e7f052f979af0f6a8283d4e14f3996)
---
 pkgs/by-name/hy/hydra-builder/package.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/by-name/hy/hydra-builder/package.nix b/pkgs/by-name/hy/hydra-builder/package.nix
index 7efd9f4e98be..808a7c31dd53 100644
--- a/pkgs/by-name/hy/hydra-builder/package.nix
+++ b/pkgs/by-name/hy/hydra-builder/package.nix
@@ -25,6 +25,17 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   buildFeatures = lib.optional withOtel "otel";
 
+  # The sqlx-macros proc macro links against sqlite on the build platform.
+  depsBuildBuild = [
+    pkg-config
+    sqlite
+  ];
+
+  # The pkg-config crate uses HOST_PKG_CONFIG for build scripts of crates
+  # compiled for the build platform (proc macros and their dependencies),
+  # instead of PKG_CONFIG, which points to the host pkg-config.
+  env.HOST_PKG_CONFIG = "pkg-config";
+
   nativeBuildInputs = [
     pkg-config
     protobuf
