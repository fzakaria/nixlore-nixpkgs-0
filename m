From: "LorenzBischof" <1837725+LorenzBischof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rethinkdb: fix build with GCC 16 by using system jemalloc
Date: Sat, 14 Nov 2026 13:04:57 +0000
Message-ID: <588163.patch.47cb41550d9a@nixpkgs.nixlore.dev>
In-Reply-To: <588163@nixpkgs.nixlore.dev>
References: <588163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588163/commits/47cb41550d9a687308eba40614fe82a2de8b7315
X-GitHub-Login: LorenzBischof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/re/rethinkdb/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/re/rethinkdb/package.nix b/pkgs/by-name/re/rethinkdb/package.nix
index 9e1cfd5891c8..f822aefded66 100644
--- a/pkgs/by-name/re/rethinkdb/package.nix
+++ b/pkgs/by-name/re/rethinkdb/package.nix
@@ -40,6 +40,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   configureFlags = lib.optionals (!stdenv.hostPlatform.isDarwin) [
     "--with-jemalloc"
+    "--dynamic=jemalloc"
     "--lib-path=${jemalloc}/lib"
   ];
 
