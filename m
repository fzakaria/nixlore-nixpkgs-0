From: =?utf-8?q?Stanis=C5=82aw_Pitucha?= <git@viraptor.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] misskey: remove unused xcbuild dependency
Date: Sat, 25 Apr 2026 11:14:40 +0000
Message-ID: <513342.patch.35e8ddca56e1@nixpkgs.nixlore.dev>
In-Reply-To: <513342@nixpkgs.nixlore.dev>
References: <513342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513342/commits/35e8ddca56e197eb49b59fa2d92318c10fc6581f
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mi/misskey/package.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/by-name/mi/misskey/package.nix b/pkgs/by-name/mi/misskey/package.nix
index d9fa43dc2963..b9ef0a724d9b 100644
--- a/pkgs/by-name/mi/misskey/package.nix
+++ b/pkgs/by-name/mi/misskey/package.nix
@@ -14,7 +14,6 @@
   jemalloc,
   ffmpeg-headless,
   writeShellScript,
-  xcbuild,
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "misskey";
@@ -48,8 +47,7 @@ stdenv.mkDerivation (finalAttrs: {
     pnpm_9
     makeWrapper
     python3
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isDarwin [ xcbuild ];
+  ];
 
   # https://nixos.org/manual/nixpkgs/unstable/#javascript-pnpm
   pnpmDeps = fetchPnpmDeps {
