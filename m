From: "ajs124" <git@ajs124.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xtris: fix build
Date: Tue, 03 Mar 2026 16:02:06 +0000
Message-ID: <496257.patch.5abe1d63df8e@nixpkgs.nixlore.dev>
In-Reply-To: <496257@nixpkgs.nixlore.dev>
References: <496257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496257/commits/5abe1d63df8e034330805d7f22fde18d764b25e3
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xt/xtris/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/xt/xtris/package.nix b/pkgs/by-name/xt/xtris/package.nix
index d0a189acc515..2ecb57d9ec6d 100644
--- a/pkgs/by-name/xt/xtris/package.nix
+++ b/pkgs/by-name/xt/xtris/package.nix
@@ -26,6 +26,8 @@ stdenv.mkDerivation (finalAttrs: {
   '';
   buildInputs = [ libx11 ];
 
+  env.NIX_CFLAGS_COMPILE = "-Wno-error=incompatible-pointer-types";
+
   makeFlags = [ "CC=${stdenv.cc.targetPrefix}cc" ];
 
   meta = {
