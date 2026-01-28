From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/19] xdvdfs-cli: fix cargoTestFlags/cargoBuildFlags for structuredAttrs
Date: Wed, 28 Jan 2026 11:18:58 +0000
Message-ID: <484699.patch.a9bfaf1ca8c8@nixpkgs.nixlore.dev>
In-Reply-To: <484699@nixpkgs.nixlore.dev>
References: <484699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484699/commits/a9bfaf1ca8c86e025e11145dcf19783d37b8a05a
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xd/xdvdfs-cli/package.nix | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/xd/xdvdfs-cli/package.nix b/pkgs/by-name/xd/xdvdfs-cli/package.nix
index 6a3f7769a99c..14a6892784fc 100644
--- a/pkgs/by-name/xd/xdvdfs-cli/package.nix
+++ b/pkgs/by-name/xd/xdvdfs-cli/package.nix
@@ -19,8 +19,14 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   cargoHash = "sha256-vNCqfXsPjb3mph28YuYKpWTs9VHbIcXs6GVn4XgQKtQ=";
 
-  cargoBuildFlags = [ "--package xdvdfs-cli" ];
-  cargoTestFlags = [ "--package xdvdfs-cli" ];
+  cargoBuildFlags = [
+    "--package"
+    "xdvdfs-cli"
+  ];
+  cargoTestFlags = [
+    "--package"
+    "xdvdfs-cli"
+  ];
 
   nativeInstallCheckInputs = [ versionCheckHook ];
   versionCheckProgram = "${placeholder "out"}/bin/xdvdfs";
