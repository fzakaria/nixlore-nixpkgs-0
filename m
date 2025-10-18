From: "Erdem Guner" <gunererd@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] helix-health: 1.0.2 -> 1.0.3, use buildGoModule
Date: Sat, 18 Oct 2025 14:51:33 +0000
Message-ID: <453245.patch.073b8f189edd@nixpkgs.nixlore.dev>
In-Reply-To: <453245@nixpkgs.nixlore.dev>
References: <453245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453245/commits/073b8f189edd6bffa779c6f1b9396af79afa490a
X-GitHub-Login: gunererd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Update to version 1.0.3 which uses Go 1.24.5
- Switch from buildGo125Module to standard buildGoModule
- Use tag parameter instead of rev for better semantics
- Remove postPatch workaround (no longer needed)
---
 pkgs/by-name/he/helix-health/package.nix | 16 +++++-----------
 1 file changed, 5 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/he/helix-health/package.nix b/pkgs/by-name/he/helix-health/package.nix
index 557850a7cf84..ba3531b34f55 100644
--- a/pkgs/by-name/he/helix-health/package.nix
+++ b/pkgs/by-name/he/helix-health/package.nix
@@ -1,30 +1,24 @@
 {
   lib,
-  buildGo125Module,
+  buildGoModule,
   fetchFromGitHub,
   makeWrapper,
   helix,
 }:
 
-buildGo125Module (finalAttrs: {
+buildGoModule (finalAttrs: {
   pname = "helix-health";
-  version = "1.0.2";
+  version = "1.0.3";
 
   src = fetchFromGitHub {
     owner = "gunererd";
     repo = "helix-health";
-    rev = "v${finalAttrs.version}";
-    hash = "sha256-zfdensdAOo4VtJWl3k5o/zfeu/9DddW85aq6VI1ZZRw=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-fuU8LVV30QMqpYvw1It1YBtgZ1iYmOdELOhwXk9wYio=";
   };
 
   vendorHash = "sha256-BStOOu6GxqKToSA9cEyIzJdgK2T7PPhfReuacFnh2fU=";
 
-  # Temporarily patch go.mod to work with available Go version
-  postPatch = ''
-    substituteInPlace go.mod \
-      --replace "go 1.25.2" "go 1.25.1"
-  '';
-
   nativeBuildInputs = [ makeWrapper ];
 
   ldflags = [
