From: "Aleksana" <alexander.huang.y@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] aws-lc: fix tests in sandboxed darwin
Date: Wed, 23 Jul 2025 02:45:14 +0000
Message-ID: <427628.patch.25cfd534c432@nixpkgs.nixlore.dev>
In-Reply-To: <427628@nixpkgs.nixlore.dev>
References: <427628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427628/commits/25cfd534c432f57751a19b40bc2eb9ae71e49af8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/aw/aws-lc/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/aw/aws-lc/package.nix b/pkgs/by-name/aw/aws-lc/package.nix
index 90d19396ac5d..51da17e1f2ab 100644
--- a/pkgs/by-name/aw/aws-lc/package.nix
+++ b/pkgs/by-name/aw/aws-lc/package.nix
@@ -60,6 +60,8 @@ stdenv.mkDerivation (finalAttrs: {
     done
   '';
 
+  __darwinAllowLocalNetworking = true;
+
   passthru.tests = {
     version = testers.testVersion {
       package = aws-lc;
