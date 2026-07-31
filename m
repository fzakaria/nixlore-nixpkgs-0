From: "SandaruKasa" <sandarukasa@ya.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] explain: `enableParallelBuilding`
Date: Fri, 31 Jul 2026 01:28:16 +0000
Message-ID: <547609.patch.c9ac275ee362@nixpkgs.nixlore.dev>
In-Reply-To: <547609@nixpkgs.nixlore.dev>
References: <547609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547609/commits/c9ac275ee3621fa25835f7868da5358e5cc7b3b9
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Speeds up the build from 6m38s to 1m38s
(most of which is single-threaded ./configure)
on 12-thread AMD Ryzen 5 4600H.

Does not change the output (modulo path).
---
 pkgs/by-name/ex/explain/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ex/explain/package.nix b/pkgs/by-name/ex/explain/package.nix
index c78707b4a050..4e432011d31b 100644
--- a/pkgs/by-name/ex/explain/package.nix
+++ b/pkgs/by-name/ex/explain/package.nix
@@ -22,6 +22,8 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-KIY7ZezMdJNOI3ysQTZMs8GALDbJ4jGO0EF0YP7oP4A=";
   };
 
+  enableParallelBuilding = true;
+
   patches =
     let
       debian-src = "https://sources.debian.org/data/main";
