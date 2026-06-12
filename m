From: "SandaruKasa" <sandarukasa@ya.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] libfaketime: `strictDeps` & `enableParallelBuilding`
Date: Fri, 12 Jun 2026 23:14:58 +0000
Message-ID: <531182.patch.c9b84bea7611@nixpkgs.nixlore.dev>
In-Reply-To: <531182@nixpkgs.nixlore.dev>
References: <531182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531182/commits/c9b84bea7611c54cf57768833a3b6a28775144e5
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nix store make-content-addressed` gives the same output
before and after this change.

The speedup from `enableParallelBuilding` is only
39s -> 36s on my machine, but why not?
---
 pkgs/by-name/li/libfaketime/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/li/libfaketime/package.nix b/pkgs/by-name/li/libfaketime/package.nix
index d66ac6704ecb..cf5c047850da 100644
--- a/pkgs/by-name/li/libfaketime/package.nix
+++ b/pkgs/by-name/li/libfaketime/package.nix
@@ -72,6 +72,8 @@ stdenv.mkDerivation (finalAttrs: {
   doCheck = true;
 
   __structuredAttrs = true;
+  structDeps = true;
+  enableParallelBuilding = true;
 
   meta = {
     description = "Report faked system time to programs without having to change the system-wide time";
