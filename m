From: "Lukas Nagel" <lukasnagel@fastmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] libmspub: fix build with gcc 16
Date: Thu, 01 Oct 2026 11:51:41 +0000
Message-ID: <568996.patch.55ac4be9d746@nixpkgs.nixlore.dev>
In-Reply-To: <568996@nixpkgs.nixlore.dev>
References: <568996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568996/commits/55ac4be9d746b9a86610f73d8803895c44e19965
X-GitHub-Login: lukasngl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libmspub/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/li/libmspub/package.nix b/pkgs/by-name/li/libmspub/package.nix
index d657f7cd3bc6..cab88cdc233e 100644
--- a/pkgs/by-name/li/libmspub/package.nix
+++ b/pkgs/by-name/li/libmspub/package.nix
@@ -31,6 +31,10 @@ stdenv.mkDerivation (finalAttrs: {
 
   configureFlags = [ "--with-docs" ];
 
+  env = {
+    CXXFLAGS = "-std=gnu++17";
+  };
+
   patches = [
     (fetchpatch {
       url = "https://gitlab.archlinux.org/archlinux/packaging/packages/libmspub/-/raw/8721a52e09e14f905311abd3d5f2ad9bb3fe78a2/buildfix.diff";
