From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] inetutils: fix with `deprecated-features = rec-set-dynamic-attrs`
Date: Wed, 18 Feb 2026 06:35:13 +0000
Message-ID: <491650.patch.09bbdee04ef3@nixpkgs.nixlore.dev>
In-Reply-To: <491650@nixpkgs.nixlore.dev>
References: <491650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491650/commits/09bbdee04ef3100d311ba9e2c84daaebda8e3f45
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same motivation for all of that as a7b37ea693a4e1fc0472b74bc7c70463cf35122d
& https://github.com/NixOS/nixpkgs/pull/479126#issuecomment-3738128196
---
 pkgs/by-name/in/inetutils/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/in/inetutils/package.nix b/pkgs/by-name/in/inetutils/package.nix
index a5177f061375..b51d3dcc38bd 100644
--- a/pkgs/by-name/in/inetutils/package.nix
+++ b/pkgs/by-name/in/inetutils/package.nix
@@ -10,12 +10,12 @@
   libxcrypt,
   util-linux,
 }:
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "inetutils";
   version = "2.7";
 
   src = fetchurl {
-    url = "mirror://gnu/${pname}/${pname}-${version}.tar.gz";
+    url = "mirror://gnu/${finalAttrs.pname}/${finalAttrs.pname}-${finalAttrs.version}.tar.gz";
     hash = "sha256-oVa+HN48XA/+/CYhgNk2mmBIQIeQeqVUxieH0vQOwIY=";
   };
 
@@ -123,4 +123,4 @@ stdenv.mkDerivation rec {
     */
     priority = (util-linux.meta.priority or lib.meta.defaultPriority) + 1;
   };
-}
+})
