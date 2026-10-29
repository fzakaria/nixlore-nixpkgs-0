From: "Marie Ramlow" <marie@marie.cologne>
To: nixpkgs@nixlore.dev
Subject: [PATCH 005/100] cargo-nextest: remove dependency on aws-lc
Date: Thu, 29 Oct 2026 06:08:56 +0000
Message-ID: <580394.patch.7c03acad87b3@nixpkgs.nixlore.dev>
In-Reply-To: <580394@nixpkgs.nixlore.dev>
References: <580394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580394/commits/7c03acad87b38cc5bf3eb6bf175836ff90c87f09
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Partially reverts 1032124b9fb6
---
 pkgs/by-name/ca/cargo-nextest/package.nix | 13 +++++++++++--
 1 file changed, 11 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ca/cargo-nextest/package.nix b/pkgs/by-name/ca/cargo-nextest/package.nix
index 31a0b3c04c22..5797698b3faa 100644
--- a/pkgs/by-name/ca/cargo-nextest/package.nix
+++ b/pkgs/by-name/ca/cargo-nextest/package.nix
@@ -4,7 +4,6 @@
   rustPlatform,
   fetchFromGitHub,
   pkg-config,
-  aws-lc,
   zstd,
   nix-update-script,
 }:
@@ -24,12 +23,22 @@ rustPlatform.buildRustPackage (finalAttrs: {
     ./no-dtrace-macos.patch
   ];
 
+  # Replace nextest-workspace-hack, otherwise we would still depend on aws-lc
+  postPatch = ''
+    cat > workspace-hack/Cargo.toml <<EOF
+    [package]
+    name = "nextest-workspace-hack"
+    version = "0.1.0"
+    edition.workspace = true
+    publish = false
+    EOF
+  '';
+
   cargoHash = "sha256-Qss1AxTNR68C0F/OT8qLHhKdxwzr+b/TeIIQQRfHdfQ=";
 
   nativeBuildInputs = [ pkg-config ];
 
   buildInputs = [
-    aws-lc
     zstd
   ];
 
