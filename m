From: "Joslyn Esser" <joslyn.esser@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] spacetimedb: rebuild 1.3.0 to fix GIT_HASH
Date: Tue, 19 Aug 2025 21:13:59 +0000
Message-ID: <435103.patch.6ebf998ed060@nixpkgs.nixlore.dev>
In-Reply-To: <435103@nixpkgs.nixlore.dev>
References: <435103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435103/commits/6ebf998ed060a09a8af4303cfdda5addfdb2d5b9
X-GitHub-Login: joslynesser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

git directory needed by build.rs to set GIT_HASH at compile time
for use in code generation and CLI version output

see https://github.com/clockworklabs/SpacetimeDB/pull/2673
---
 pkgs/by-name/sp/spacetimedb/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/sp/spacetimedb/package.nix b/pkgs/by-name/sp/spacetimedb/package.nix
index b7101fe064e6..c1a2d803decc 100644
--- a/pkgs/by-name/sp/spacetimedb/package.nix
+++ b/pkgs/by-name/sp/spacetimedb/package.nix
@@ -19,7 +19,9 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "clockworklabs";
     repo = "spacetimedb";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-KslKsTVhc4xz1XMkkk40tqVZnLoL9UuSPvFHvdZ5vrI=";
+    hash = "sha256-3wuHR/dibB/JdDBxNLdch5Mlqbq/xnm3nWojyaTY9wE=";
+    # required for build.rs to set GIT_HASH for compile time
+    leaveDotGit = true;
   };
 
   cargoHash = "sha256-DpGKSWCXSp7fvA1OdZ4YZnanvmKlnxBGsyhEThNwkGo=";
