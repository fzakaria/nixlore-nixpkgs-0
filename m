From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] clean: fix build with gcc 15
Date: Wed, 25 Mar 2026 02:33:53 +0000
Message-ID: <503226.patch.0221b4fa70c8@nixpkgs.nixlore.dev>
In-Reply-To: <503226@nixpkgs.nixlore.dev>
References: <503226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503226/commits/0221b4fa70c89f046552bd30e5873a8757f63205
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cl/clean/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/cl/clean/package.nix b/pkgs/by-name/cl/clean/package.nix
index c75a7296b6ae..6a51494bfb81 100644
--- a/pkgs/by-name/cl/clean/package.nix
+++ b/pkgs/by-name/cl/clean/package.nix
@@ -40,6 +40,8 @@ stdenv.mkDerivation (finalAttrs: {
       --replace-fail /usr/bin/gcc ${gcc}/bin/gcc
   '';
 
+  env.NIX_CFLAGS_COMPILE = "-std=gnu17";
+
   buildFlags = [ "-C src/" ];
 
   # do not strip libraries and executables since all symbols since they are
