From: "Sam" <30577766+Samasaur1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] kvazaar: drop upstreamed patch
Date: Sun, 16 Nov 2025 07:55:38 +0000
Message-ID: <462160.patch.1589c50db34f@nixpkgs.nixlore.dev>
In-Reply-To: <462160@nixpkgs.nixlore.dev>
References: <462160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462160/commits/1589c50db34fc465129de19477b4be9c87b93404
X-GitHub-Login: Samasaur1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/kv/kvazaar/package.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/by-name/kv/kvazaar/package.nix b/pkgs/by-name/kv/kvazaar/package.nix
index b28157fa4245..fb70ca17aac7 100644
--- a/pkgs/by-name/kv/kvazaar/package.nix
+++ b/pkgs/by-name/kv/kvazaar/package.nix
@@ -21,10 +21,7 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-Th30XO3m4GVeDvdb/RIwKT6+To9C/YU7y8s8hm7vPi0=";
   };
 
-  # https://github.com/ultravideo/kvazaar/pull/426
   postPatch = ''
-    substituteInPlace CMakeLists.txt --replace-fail 'NOT LINUX' 'NOT LINUX AND NOT BSD'
-
     substituteInPlace tests/util.sh --replace-fail '../libtool' '${lib.getExe libtool}'
     substituteInPlace tests/util.sh --replace-fail 'TAppDecoderStatic' '${lib.getExe' hm "TAppDecoder"}'
 
