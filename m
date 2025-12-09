From: "Summer Tea" <zestypurple@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] rust-script: add updateScript
Date: Tue, 09 Dec 2025 23:23:31 +0000
Message-ID: <469442.patch.98590a54bd51@nixpkgs.nixlore.dev>
In-Reply-To: <469442@nixpkgs.nixlore.dev>
References: <469442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469442/commits/98590a54bd511a70f73a0c8e6f9f5666629a0674
X-GitHub-Login: acuteaangle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ru/rust-script/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/ru/rust-script/package.nix b/pkgs/by-name/ru/rust-script/package.nix
index 735318d61908..4e3009708e9d 100644
--- a/pkgs/by-name/ru/rust-script/package.nix
+++ b/pkgs/by-name/ru/rust-script/package.nix
@@ -3,6 +3,7 @@
   rustPlatform,
   fetchFromGitHub,
   pkgs,
+  nix-update-script,
 }:
 
 rustPlatform.buildRustPackage rec {
@@ -25,6 +26,8 @@ rustPlatform.buildRustPackage rec {
       --prefix PATH : ${lib.makeBinPath [ pkgs.cargo ]}
   '';
 
+  passthru.updateScript = nix-update-script { };
+
   # tests require network access
   doCheck = false;
 
