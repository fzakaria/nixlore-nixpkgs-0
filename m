From: "Haylin Moore" <me@haylinmoore.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] idmail: fix build with system sqlite
Date: Tue, 10 Nov 2026 16:44:06 +0000
Message-ID: <586241.patch.54fe3f7579a7@nixpkgs.nixlore.dev>
In-Reply-To: <586241@nixpkgs.nixlore.dev>
References: <586241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586241/commits/54fe3f7579a7fd45abe644aa75445799a5b6591e
X-GitHub-Login: haylinmoore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/id/idmail/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/id/idmail/package.nix b/pkgs/by-name/id/idmail/package.nix
index 9be259030596..2bee8fb90cfc 100644
--- a/pkgs/by-name/id/idmail/package.nix
+++ b/pkgs/by-name/id/idmail/package.nix
@@ -6,7 +6,9 @@
   rustc,
   makeWrapper,
   nix-update-script,
+  pkg-config,
   rustPlatform,
+  sqlite,
   tailwindcss_3,
   wasm-bindgen-cli_0_2_106,
 }:
@@ -35,7 +37,11 @@ rustPlatform.buildRustPackage (finalAttrs: {
     rustc.llvmPackages.lld
     tailwindcss_3
     makeWrapper
+    pkg-config
   ];
+
+  buildInputs = [ sqlite ];
+
   buildPhase = ''
     runHook preBuild
 
