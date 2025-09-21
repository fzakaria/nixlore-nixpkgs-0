From: "Anthony ROUSSEL" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] terraform-docs: pin buildGoModule to 1.24
Date: Sun, 21 Sep 2025 19:52:33 +0000
Message-ID: <445041.patch.cfeec4150a45@nixpkgs.nixlore.dev>
In-Reply-To: <445041@nixpkgs.nixlore.dev>
References: <445041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445041/commits/cfeec4150a45579391e20da408258935c3d1b852
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/te/terraform-docs/package.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/te/terraform-docs/package.nix b/pkgs/by-name/te/terraform-docs/package.nix
index fbee13db8c5c..5dd27067b76c 100644
--- a/pkgs/by-name/te/terraform-docs/package.nix
+++ b/pkgs/by-name/te/terraform-docs/package.nix
@@ -1,11 +1,15 @@
 {
   stdenv,
   lib,
-  buildGoModule,
+  # Build fails with Go 1.25, with the following error:
+  # 'vendor/golang.org/x/tools/internal/tokeninternal/tokeninternal.go:64:9: invalid array length -delta * delta (constant -256 of type int64)'
+  # Wait for upstream to update their vendored dependencies before unpinning.
+  buildGo124Module,
   fetchFromGitHub,
   installShellFiles,
 }:
-buildGoModule rec {
+
+buildGo124Module rec {
   pname = "terraform-docs";
   version = "0.20.0";
 
