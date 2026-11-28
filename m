From: "Sachin Sankar" <mail.sachinsankar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] localsend-cli: enable __darwinAllowLocalNetworking
Date: Sat, 28 Nov 2026 21:53:59 +0000
Message-ID: <594735.patch.496440edd821@nixpkgs.nixlore.dev>
In-Reply-To: <594735@nixpkgs.nixlore.dev>
References: <594735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594735/commits/496440edd8214dec2e8db787b4e95825d27dd29a
X-GitHub-Login: sachin-sankar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fixes test failures in darwin sandboxes
---
 pkgs/by-name/lo/localsend-cli/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/lo/localsend-cli/package.nix b/pkgs/by-name/lo/localsend-cli/package.nix
index 444ad745ad83..6c4d63764c0c 100644
--- a/pkgs/by-name/lo/localsend-cli/package.nix
+++ b/pkgs/by-name/lo/localsend-cli/package.nix
@@ -8,6 +8,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   pname = "localsend-cli";
   version = "1.19.0";
   __structuredAttrs = true;
+  __darwinAllowLocalNetworking = true;
 
   src = fetchFromGitHub {
     owner = "localsend";
