From: "Shawn8901" <shawn8901@googlemail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] victorialogs: explicitly disable CGO This fixes a build failure introduced by NixOS#442965 (08aadbf, dbb57d8) on aarch64-linux. This change got restricted to only enable PIE when CGO_ENABLED=1, which is the default for our builder (4d1d61c)
Date: Sat, 15 Nov 2025 15:14:47 +0000
Message-ID: <461947.patch.c61ec47ad1e1@nixpkgs.nixlore.dev>
In-Reply-To: <461947@nixpkgs.nixlore.dev>
References: <461947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461947/commits/c61ec47ad1e1fd8e4d2bafe473b5aebb19a94f86
X-GitHub-Login: Shawn8901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We can revert this for now when ce37d84 reached master.
---
 pkgs/by-name/vi/victorialogs/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/vi/victorialogs/package.nix b/pkgs/by-name/vi/victorialogs/package.nix
index c4723ac7b76d..922fda1e26b8 100644
--- a/pkgs/by-name/vi/victorialogs/package.nix
+++ b/pkgs/by-name/vi/victorialogs/package.nix
@@ -20,6 +20,7 @@ buildGoModule (finalAttrs: {
   };
 
   vendorHash = null;
+  env.CGO_ENABLED = 0;
 
   subPackages =
     lib.optionals withServer [
