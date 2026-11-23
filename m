From: "misuzu" <bakalolka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hydra-builder: fix cross-compilation
Date: Mon, 23 Nov 2026 14:00:24 +0000
Message-ID: <592138.patch.ce443fed36e7@nixpkgs.nixlore.dev>
In-Reply-To: <592138@nixpkgs.nixlore.dev>
References: <592138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592138/commits/ce443fed36e7f052f979af0f6a8283d4e14f3996
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hy/hydra-builder/package.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/by-name/hy/hydra-builder/package.nix b/pkgs/by-name/hy/hydra-builder/package.nix
index b684e2de31af..96d339a2f5ef 100644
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
