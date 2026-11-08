From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nodtool: fix build
Date: Sun, 08 Nov 2026 19:05:27 +0000
Message-ID: <585052.patch.9d775f32a8fb@nixpkgs.nixlore.dev>
In-Reply-To: <585052@nixpkgs.nixlore.dev>
References: <585052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585052/commits/9d775f32a8fb31043ad73ea01a2017dac735a049
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/no/nodtool/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/no/nodtool/package.nix b/pkgs/by-name/no/nodtool/package.nix
index cc7409283493..e157efa7107b 100644
--- a/pkgs/by-name/no/nodtool/package.nix
+++ b/pkgs/by-name/no/nodtool/package.nix
@@ -4,6 +4,8 @@
   fetchFromGitHub,
   rustPlatform,
   cmake,
+  pkg-config,
+  zstd,
   git,
   versionCheckHook,
   nix-update-script,
@@ -25,8 +27,11 @@ rustPlatform.buildRustPackage (finalAttrs: {
   nativeBuildInputs = [
     cmake
     git
+    pkg-config
   ];
 
+  buildInputs = [ zstd ];
+
   cargoBuildFlags = [
     "-p"
     "nodtool"
