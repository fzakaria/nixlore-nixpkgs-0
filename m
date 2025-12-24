From: "Brandon Bennett" <bbennett@coreweave.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fira-go: fix fetchzip usage
Date: Wed, 24 Dec 2025 20:07:48 +0000
Message-ID: <473919.patch.65cb625e0ab2@nixpkgs.nixlore.dev>
In-Reply-To: <473919@nixpkgs.nixlore.dev>
References: <473919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473919/commits/65cb625e0ab20ac2294f88855d9061c6d320fd5f
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 6a16cfa1ad559a5026fd1d94294b9ba924329078)
---
 pkgs/by-name/fi/fira-go/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/fi/fira-go/package.nix b/pkgs/by-name/fi/fira-go/package.nix
index c7458d9ea699..669601ea3206 100644
--- a/pkgs/by-name/fi/fira-go/package.nix
+++ b/pkgs/by-name/fi/fira-go/package.nix
@@ -13,6 +13,7 @@ stdenvNoCC.mkDerivation rec {
       lib.replaceStrings [ "." ] [ "" ] version
     }.zip";
     hash = "sha256-+lw4dh7G/Xv3pzGXdMUl9xNc2Nk7wUOAh+lq3K1LrXs=";
+    stripRoot = false;
   };
 
   installPhase = ''
