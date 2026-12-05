From: "Adam Dinwoodie" <adam@dinwoodie.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cwtch: fix src download
Date: Sat, 05 Dec 2026 11:15:55 +0000
Message-ID: <597894.patch.345827ba7cbe@nixpkgs.nixlore.dev>
In-Reply-To: <597894@nixpkgs.nixlore.dev>
References: <597894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597894/commits/345827ba7cbe3db4990b18895cb355d25b390a75
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The previous URL was producing 403 errors, so switch to the one
documented at https://git.openprivacy.ca/cwtch.im/autobindings/

(cherry picked from commit 3c553714b0c753fbe3f15b364c6aa58aa6d892f0)
---
 pkgs/by-name/cw/cwtch/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/cw/cwtch/package.nix b/pkgs/by-name/cw/cwtch/package.nix
index 3d08e39bcd6a..c875fc3d63cf 100644
--- a/pkgs/by-name/cw/cwtch/package.nix
+++ b/pkgs/by-name/cw/cwtch/package.nix
@@ -9,7 +9,7 @@ buildGoModule (finalAttrs: {
   version = "0.3.1";
   # This Gitea instance has archive downloads disabled, so: fetchgit
   src = fetchgit {
-    url = "https://git.openprivacy.ca/cwtch.im/autobindings.git";
+    url = "https://git.openprivacy.ca/cwtch.im/autobindings";
     rev = "v${finalAttrs.version}";
     hash = "sha256-2cxCLn3yDIsMkZzWVzBSTYHAoqifVCdMs2ygSGe3Ggw=";
   };
