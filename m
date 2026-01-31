From: "Gus" <58223632+thegu5@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rpcemu: fix build with gcc 15
Date: Sat, 31 Jan 2026 05:47:44 +0000
Message-ID: <485561.patch.a1b8f5915fca@nixpkgs.nixlore.dev>
In-Reply-To: <485561@nixpkgs.nixlore.dev>
References: <485561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485561/commits/a1b8f5915fcad6deafa2cd75b53cd6ff56e7dc52
X-GitHub-Login: thegu5
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rp/rpcemu/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/rp/rpcemu/package.nix b/pkgs/by-name/rp/rpcemu/package.nix
index 50e1ea55d587..58d6335f2c0e 100644
--- a/pkgs/by-name/rp/rpcemu/package.nix
+++ b/pkgs/by-name/rp/rpcemu/package.nix
@@ -12,6 +12,8 @@ stdenv.mkDerivation (finalAttrs: {
   pname = "rpcemu";
   version = "0.9.5";
 
+  env.NIX_CFLAGS_COMPILE = "-std=gnu17";
+
   src = fetchhg {
     url = "http://www.home.marutan.net/hg/rpcemu";
     rev = "release_${finalAttrs.version}";
