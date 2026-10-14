From: "Aidan Denlinger" <47428697+aidandenlinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xhosts: restrict to linux platform
Date: Wed, 14 Oct 2026 03:58:21 +0000
Message-ID: <573875.patch.51d9f8f47a37@nixpkgs.nixlore.dev>
In-Reply-To: <573875@nixpkgs.nixlore.dev>
References: <573875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573875/commits/51d9f8f47a373f741f4bacdc04599ef0848e2482
X-GitHub-Login: aidandenlinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Name Service Switch (NSS) modules are a glibc feature.
---
 pkgs/by-name/xh/xhosts/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/xh/xhosts/package.nix b/pkgs/by-name/xh/xhosts/package.nix
index ad4999bf8ec3..3a2ddd582d37 100644
--- a/pkgs/by-name/xh/xhosts/package.nix
+++ b/pkgs/by-name/xh/xhosts/package.nix
@@ -31,5 +31,6 @@ rustPlatform.buildRustPackage {
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ matthewcroughan ];
     mainProgram = "nss-xhosts";
+    platforms = lib.platforms.linux;
   };
 }
