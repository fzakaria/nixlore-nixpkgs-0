From: "KFears" <kfearsoff@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sockseek: use nix-update-script for auto-updates
Date: Wed, 02 Dec 2026 07:19:52 +0000
Message-ID: <596459.patch.9764bfdc157b@nixpkgs.nixlore.dev>
In-Reply-To: <596459@nixpkgs.nixlore.dev>
References: <596459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596459/commits/9764bfdc157b11bc5605508403cc2f649d87f940
X-GitHub-Login: KFearsoff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: KFears <kfearsoff@gmail.com>
---
 pkgs/by-name/so/sockseek/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/so/sockseek/package.nix b/pkgs/by-name/so/sockseek/package.nix
index 4ec17ef3ee3e..71020b851377 100644
--- a/pkgs/by-name/so/sockseek/package.nix
+++ b/pkgs/by-name/so/sockseek/package.nix
@@ -8,6 +8,7 @@
   zlib,
   dotnetCorePackages,
   lib,
+  nix-update-script,
 }:
 let
   version = "3.1.0";
@@ -46,6 +47,10 @@ buildDotnetModule {
   ];
   executables = [ "sockseek" ];
 
+  passthru = {
+    updateScript = nix-update-script { };
+  };
+
   meta = {
     description = "Advanced download tool for Soulseek, soon a client";
     homepage = "https://github.com/fiso64/sockseek";
