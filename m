From: "Tom Herbers" <mail@tomherbers.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] yanic: add passthru.updateScript
Date: Sat, 10 Oct 2026 21:05:03 +0000
Message-ID: <572600.patch.cc78716ef982@nixpkgs.nixlore.dev>
In-Reply-To: <572600@nixpkgs.nixlore.dev>
References: <572600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572600/commits/cc78716ef9828f0f4fb61c61cda09e5102ee79b7
X-GitHub-Login: herbetom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ya/yanic/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/ya/yanic/package.nix b/pkgs/by-name/ya/yanic/package.nix
index fcbb542f680a..3edbca055dcb 100644
--- a/pkgs/by-name/ya/yanic/package.nix
+++ b/pkgs/by-name/ya/yanic/package.nix
@@ -4,6 +4,7 @@
   buildGoModule,
   fetchFromCodeberg,
   installShellFiles,
+  nix-update-script,
 }:
 
 buildGoModule (finalAttrs: {
@@ -37,6 +38,8 @@ buildGoModule (finalAttrs: {
       --zsh <($out/bin/yanic completion zsh)
   '';
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "Tool to collect and aggregate respondd data";
     homepage = "https://freifunkbremen.codeberg.page/yanic";
