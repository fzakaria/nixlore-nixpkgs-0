From: "Grayson Tinker" <graysontinker@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] selfci: use system libgit2
Date: Sun, 08 Nov 2026 22:44:10 +0000
Message-ID: <585161.patch.7308730a862d@nixpkgs.nixlore.dev>
In-Reply-To: <585161@nixpkgs.nixlore.dev>
References: <585161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585161/commits/7308730a862deebae36a7f2376b55a9e6ed3a66e
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/se/selfci/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/se/selfci/package.nix b/pkgs/by-name/se/selfci/package.nix
index 2ebeebb79f19..ab7958eb878a 100644
--- a/pkgs/by-name/se/selfci/package.nix
+++ b/pkgs/by-name/se/selfci/package.nix
@@ -4,6 +4,8 @@
   nix-update-script,
   rustPlatform,
   git,
+  libgit2,
+  pkg-config,
   makeWrapper,
 }:
 
@@ -22,6 +24,11 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   nativeBuildInputs = [
     makeWrapper
+    pkg-config
+  ];
+
+  buildInputs = [
+    libgit2
   ];
 
   doCheck = false;
