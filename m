From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] sendgmail: fix sourceRoot
Date: Tue, 25 Nov 2025 10:52:40 +0000
Message-ID: <464888.patch.be3785373213@nixpkgs.nixlore.dev>
In-Reply-To: <464888@nixpkgs.nixlore.dev>
References: <464888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464888/commits/be37853732137e299bc804baa7b0a3198eb6d8e4
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/se/sendgmail/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/se/sendgmail/package.nix b/pkgs/by-name/se/sendgmail/package.nix
index 11b38387fae3..18a7c91dc167 100644
--- a/pkgs/by-name/se/sendgmail/package.nix
+++ b/pkgs/by-name/se/sendgmail/package.nix
@@ -4,7 +4,7 @@
   fetchFromGitHub,
   nix-update-script,
 }:
-buildGoModule {
+buildGoModule (finalAttrs: {
   pname = "sendgmail";
   version = "0-unstable-2025-03-06";
 
@@ -15,7 +15,7 @@ buildGoModule {
     hash = "sha256-bzbTU9SA4dJKtQVkqESvV5o3l3MY4Uy7HDqo7jI3dhM=";
   };
 
-  sourceRoot = "source/go/sendgmail";
+  sourceRoot = "${finalAttrs.src.name}/go/sendgmail";
 
   vendorHash = "sha256-0pjcO2Ati+mUSw614uEL3CatHSgbgDUfOBE8bWpjmcw=";
 
@@ -29,4 +29,4 @@ buildGoModule {
     platforms = lib.platforms.unix;
     mainProgram = "sendgmail";
   };
-}
+})
