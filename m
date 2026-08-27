From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/10] go-away: buildGo125Module -> buildGoModule
Date: Thu, 27 Aug 2026 19:19:16 +0000
Message-ID: <557134.patch.1054acbe573f@nixpkgs.nixlore.dev>
In-Reply-To: <557134@nixpkgs.nixlore.dev>
References: <557134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557134/commits/1054acbe573fbf8d16c39e406a491fff63d9462c
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

tinygo now supports 1.26, so pinning go 1.25 is no longer necessary.
originally pinned in 4b065c03d8650f6e2304d58845c68d06bd0faf4a.
---
 pkgs/by-name/go/go-away/package.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/go/go-away/package.nix b/pkgs/by-name/go/go-away/package.nix
index 1336e28df751..55b31be7e04b 100644
--- a/pkgs/by-name/go/go-away/package.nix
+++ b/pkgs/by-name/go/go-away/package.nix
@@ -1,7 +1,6 @@
 {
   lib,
-  # tinygo currently only supports Go <=1.25
-  buildGo125Module,
+  buildGoModule,
   fetchFromGitea,
   nix-update-script,
 
@@ -14,7 +13,7 @@
   tinygo,
 }:
 
-buildGo125Module (finalAttrs: {
+buildGoModule (finalAttrs: {
   pname = "go-away";
   version = "0.7.0";
 
