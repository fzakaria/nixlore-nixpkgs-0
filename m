From: "Georgy Charkseliani" <giordano2407@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] corkscrew: fix build on Darwin
Date: Mon, 25 May 2026 18:49:25 +0000
Message-ID: <524140.patch.0cb195e65344@nixpkgs.nixlore.dev>
In-Reply-To: <524140@nixpkgs.nixlore.dev>
References: <524140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524140/commits/0cb195e65344223d61da55836a85455f50428cbc
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Define ANSI_FUNC so corkscrew uses ANSI C function definitions instead of legacy K&R definitions rejected by modern Clang/C23.

Assisted-by: OpenCode (openai/gpt-5.5)
(cherry picked from commit 47eb5f6f4d53cdc559004807c11574b169d17455)
---
 pkgs/by-name/co/corkscrew/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/co/corkscrew/package.nix b/pkgs/by-name/co/corkscrew/package.nix
index ac48fa7ee387..314c8767c9e4 100644
--- a/pkgs/by-name/co/corkscrew/package.nix
+++ b/pkgs/by-name/co/corkscrew/package.nix
@@ -17,6 +17,8 @@ stdenv.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [ autoreconfHook ];
 
+  env.NIX_CFLAGS_COMPILE = "-DANSI_FUNC";
+
   meta = {
     homepage = "https://github.com/bryanpkc/corkscrew";
     description = "Tool for tunneling SSH through HTTP proxies";
