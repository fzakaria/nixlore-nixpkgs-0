From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] aranym: mark as broken on darwin and aarch64 linux
Date: Mon, 03 Nov 2025 22:05:57 +0000
Message-ID: <458267.patch.882b9d6733ba@nixpkgs.nixlore.dev>
In-Reply-To: <458267@nixpkgs.nixlore.dev>
References: <458267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458267/commits/882b9d6733ba34cc121a7fe13fcce6d08575a76c
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ar/aranym/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ar/aranym/package.nix b/pkgs/by-name/ar/aranym/package.nix
index 435edc7d3274..627790626b4d 100644
--- a/pkgs/by-name/ar/aranym/package.nix
+++ b/pkgs/by-name/ar/aranym/package.nix
@@ -56,5 +56,7 @@ stdenv.mkDerivation (finalAttrs: {
     mainProgram = "aranym";
     maintainers = [ ];
     platforms = lib.platforms.unix;
+    # never successfully built on Hydra for darwin or aarch64 linux
+    broken = stdenv.hostPlatform.isDarwin || stdenv.hostPlatform.isAarch64;
   };
 })
