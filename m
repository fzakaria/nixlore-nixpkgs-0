From: "Brandon Bennett" <bbennett@coreweave.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fira-go: fix fetchzip usage
Date: Wed, 17 Dec 2025 15:45:07 +0000
Message-ID: <471702.patch.6a16cfa1ad55@nixpkgs.nixlore.dev>
In-Reply-To: <471702@nixpkgs.nixlore.dev>
References: <471702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471702/commits/6a16cfa1ad559a5026fd1d94294b9ba924329078
X-GitHub-Login: nemith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
