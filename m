From: "Holiu618" <Holiu618@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] surge-xt: fix build on aarch64-linux
Date: Wed, 14 Oct 2026 14:22:16 +0000
Message-ID: <574020.patch.49ec7d0432c6@nixpkgs.nixlore.dev>
In-Reply-To: <574020@nixpkgs.nixlore.dev>
References: <574020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574020/commits/49ec7d0432c6bd5ed9893d687602a0e50982650a
X-GitHub-Login: Holiu618
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/su/surge-xt/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/su/surge-xt/package.nix b/pkgs/by-name/su/surge-xt/package.nix
index f31724aed58d..79f7fe5db87f 100644
--- a/pkgs/by-name/su/surge-xt/package.nix
+++ b/pkgs/by-name/su/surge-xt/package.nix
@@ -39,8 +39,8 @@ stdenv.mkDerivation (finalAttrs: {
     ./clap-option.diff
   ];
 
-  # fix build w/ glibc-2.44
-  env.NIX_CFLAGS_COMPILE = "-Wno-error=discarded-qualifiers";
+  # fix build w/ glibc-2.44 and stringop-overflow in embedded sqlite
+  env.NIX_CFLAGS_COMPILE = "-Wno-error=discarded-qualifiers -Wno-error=stringop-overflow";
 
   postPatch = ''
     # see https://github.com/NixOS/nixpkgs/pull/149487#issuecomment-991747333
