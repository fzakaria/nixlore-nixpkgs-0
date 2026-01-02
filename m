From: "turtton" <top.gear7509@turtton.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xl2tpd: Fix build for GCC 15
Date: Fri, 02 Jan 2026 08:26:33 +0000
Message-ID: <476161.patch.42bde1ad8e17@nixpkgs.nixlore.dev>
In-Reply-To: <476161@nixpkgs.nixlore.dev>
References: <476161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476161/commits/42bde1ad8e17426e1c59a58ff499fae3486f0afe
X-GitHub-Login: turtton
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xl/xl2tpd/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/xl/xl2tpd/package.nix b/pkgs/by-name/xl/xl2tpd/package.nix
index 2cb59b0c20a9..9ce06a11249a 100644
--- a/pkgs/by-name/xl/xl2tpd/package.nix
+++ b/pkgs/by-name/xl/xl2tpd/package.nix
@@ -25,6 +25,8 @@ stdenv.mkDerivation rec {
 
   makeFlags = [ "PREFIX=$(out)" ];
 
+  env.NIX_CFLAGS_COMPILE = "-Wno-error=incompatible-pointer-types -std=gnu17";
+
   meta = {
     homepage = src.meta.homepage;
     description = "Layer 2 Tunnelling Protocol Daemon (RFC 2661)";
