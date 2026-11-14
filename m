From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gitsign: 0.17.1 -> 0.18.0
Date: Sat, 14 Nov 2026 08:46:45 +0000
Message-ID: <588026.patch.22fde1060102@nixpkgs.nixlore.dev>
In-Reply-To: <588026@nixpkgs.nixlore.dev>
References: <588026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588026/commits/22fde106010236cb270aa08bebee4b68ed72ad07
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/gitsign/package.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gi/gitsign/package.nix b/pkgs/by-name/gi/gitsign/package.nix
index 8b2a23ca7920..860c8ba5441b 100644
--- a/pkgs/by-name/gi/gitsign/package.nix
+++ b/pkgs/by-name/gi/gitsign/package.nix
@@ -10,15 +10,15 @@
 
 buildGoModule (finalAttrs: {
   pname = "gitsign";
-  version = "0.17.1";
+  version = "0.18.0";
 
   src = fetchFromGitHub {
     owner = "sigstore";
     repo = "gitsign";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-cXgCgHL1zy4LBYuUxJUO8unkbG1lrxC31i790+6DVv0=";
+    hash = "sha256-CglJBB8YaeWtqCmKPTHg4YozJJGiff3LpsE+6ua+5vU=";
   };
-  vendorHash = "sha256-SitjW9g+GY1YDmJP13eTGL2Om2EsV+HRrXbLb6g+w3Y=";
+  vendorHash = "sha256-PImOVmwPDSkAtJYus5i1lXsP+wt1TLDmSSgCm9M7/ks=";
 
   subPackages = [
     "."
@@ -34,6 +34,8 @@ buildGoModule (finalAttrs: {
     "-X github.com/sigstore/gitsign/pkg/version.gitVersion=${finalAttrs.version}"
   ];
 
+  __darwinAllowLocalNetworking = true;
+
   preCheck = ''
     # test all paths
     unset subPackages
