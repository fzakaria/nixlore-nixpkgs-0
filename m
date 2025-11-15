From: "Leona Maroni" <dev@leona.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] victoriametrics: explicitly disable CGO
Date: Sat, 15 Nov 2025 13:34:23 +0000
Message-ID: <461921.patch.18be5889eb20@nixpkgs.nixlore.dev>
In-Reply-To: <461921@nixpkgs.nixlore.dev>
References: <461921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461921/commits/18be5889eb20856d720d715053d7e444b2ab521a
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixes a build failure introduced by #442965 (08aadbf8d4, dbb57d8d86)
on aarch64-linux. This change got restricted to only enable PIE when
CGO_ENABLED=1, which is the default for our builder (4d1d61c75c)

We can revert this for now when ce37d84094 reached master.
---
 pkgs/by-name/vi/victoriametrics/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/vi/victoriametrics/package.nix b/pkgs/by-name/vi/victoriametrics/package.nix
index 43a9ddc37869..2a8b1be99537 100644
--- a/pkgs/by-name/vi/victoriametrics/package.nix
+++ b/pkgs/by-name/vi/victoriametrics/package.nix
@@ -23,6 +23,7 @@ buildGoModule (finalAttrs: {
   };
 
   vendorHash = null;
+  env.CGO_ENABLED = 0;
 
   subPackages =
     lib.optionals withServer [
