From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xvfb: fix darwin build
Date: Sat, 18 Apr 2026 21:19:02 +0000
Message-ID: <511235.patch.d901d0dbf2ed@nixpkgs.nixlore.dev>
In-Reply-To: <511235@nixpkgs.nixlore.dev>
References: <511235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511235/commits/d901d0dbf2ed52470154cda951c5aef242c8f70f
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It was broken by f522fd2246ab3e73a16c4c30b6e4e6a6f476d153 that dropped
--disable-xquartz without replacing it with -D meson flag.
---
 pkgs/by-name/xv/xvfb/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/xv/xvfb/package.nix b/pkgs/by-name/xv/xvfb/package.nix
index 5514f0e1415d..4f6afbc8f6b3 100644
--- a/pkgs/by-name/xv/xvfb/package.nix
+++ b/pkgs/by-name/xv/xvfb/package.nix
@@ -106,6 +106,7 @@ stdenv.mkDerivation (finalAttrs: {
   ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [
     "-Ddtrace=false"
+    "-Dxquartz=false"
   ];
 
   meta = {
