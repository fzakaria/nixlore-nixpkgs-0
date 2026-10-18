From: "kyehn" <kyehn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vfox: 1.0.11 -> 1.0.13
Date: Sun, 18 Oct 2026 07:23:47 +0000
Message-ID: <575512.patch.9b055c61a543@nixpkgs.nixlore.dev>
In-Reply-To: <575512@nixpkgs.nixlore.dev>
References: <575512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575512/commits/9b055c61a5439a959bd25a9d746d179d912c7593
X-GitHub-Login: kyehn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vf/vfox/package.nix | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/vf/vfox/package.nix b/pkgs/by-name/vf/vfox/package.nix
index c65e640237a5..e917841e265d 100644
--- a/pkgs/by-name/vf/vfox/package.nix
+++ b/pkgs/by-name/vf/vfox/package.nix
@@ -4,24 +4,30 @@
   fetchFromGitHub,
   writableTmpDirAsHomeHook,
   nix-update-script,
+  bashInteractive,
+  zsh,
 }:
 
 buildGoModule (finalAttrs: {
   pname = "vfox";
-  version = "1.0.11";
+  version = "1.0.13";
 
   src = fetchFromGitHub {
     owner = "version-fox";
     repo = "vfox";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-dTs+GY3R01pUWINLnZqGg3HBWVsLvSlhxrnecznXeZk=";
+    hash = "sha256-l/haSdbM2uQ+wYrnkvVNxiqMVBg1ZF9mKX80I40acAY=";
   };
 
   vendorHash = "sha256-494nqL6KiUk4VeKlG9YHFpgACgaYC3SR1I1EViD71Jw=";
 
   __darwinAllowLocalNetworking = true;
 
-  nativeCheckInputs = [ writableTmpDirAsHomeHook ];
+  nativeCheckInputs = [
+    bashInteractive
+    writableTmpDirAsHomeHook
+    zsh
+  ];
 
   checkFlags =
     let
