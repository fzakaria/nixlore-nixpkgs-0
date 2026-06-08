From: "Jack Rosenberg" <mail@jackr.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] lego: enable __structuredAttrs and add versionCheckHook
Date: Mon, 08 Jun 2026 10:20:26 +0000
Message-ID: <529467.patch.0cb975595ccf@nixpkgs.nixlore.dev>
In-Reply-To: <529467@nixpkgs.nixlore.dev>
References: <529467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529467/commits/0cb975595ccf47834506621e3db35fbf8ac62ca1
X-GitHub-Login: jackrosenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/le/lego/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/le/lego/package.nix b/pkgs/by-name/le/lego/package.nix
index b1bdc6982750..7569975f44ec 100644
--- a/pkgs/by-name/le/lego/package.nix
+++ b/pkgs/by-name/le/lego/package.nix
@@ -1,6 +1,7 @@
 {
   lib,
   fetchFromGitHub,
+  versionCheckHook,
   buildGoModule,
   nixosTests,
 }:
@@ -9,6 +10,8 @@ buildGoModule (finalAttrs: {
   pname = "lego";
   version = "5.2.2";
 
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "go-acme";
     repo = "lego";
@@ -19,6 +22,9 @@ buildGoModule (finalAttrs: {
   vendorHash = "sha256-PtE/3oADcNo/Vv1zZoPkzsWu8+ea2jRtt9avqjdGATs=";
 
   doCheck = false;
+  doInstallCheck = true;
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
 
   ldflags = [
     "-s"
