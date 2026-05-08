From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] soundtracker: fix build with gcc 15
Date: Fri, 08 May 2026 08:35:40 +0000
Message-ID: <517984.patch.ffcadfe15d03@nixpkgs.nixlore.dev>
In-Reply-To: <517984@nixpkgs.nixlore.dev>
References: <517984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517984/commits/ffcadfe15d03f92a08f4e06b3279105c61d7292c
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/so/soundtracker/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/so/soundtracker/package.nix b/pkgs/by-name/so/soundtracker/package.nix
index ff844e72587c..8fb4b6820388 100644
--- a/pkgs/by-name/so/soundtracker/package.nix
+++ b/pkgs/by-name/so/soundtracker/package.nix
@@ -55,6 +55,8 @@ stdenv.mkDerivation (finalAttrs: {
     "--disable-alsa"
   ];
 
+  env.NIX_CFLAGS_COMPILE = "-std=gnu17";
+
   enableParallelBuilding = true;
 
   strictDeps = true;
