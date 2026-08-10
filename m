From: "liberodark" <liberodark@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] furmark: fix eval on unsupported systems
Date: Mon, 10 Aug 2026 14:31:01 +0000
Message-ID: <551162.patch.1e5a4ba362de@nixpkgs.nixlore.dev>
In-Reply-To: <551162@nixpkgs.nixlore.dev>
References: <551162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551162/commits/1e5a4ba362de62ee1f00b779ad25ab184bf699f8
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fu/furmark/package.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/by-name/fu/furmark/package.nix b/pkgs/by-name/fu/furmark/package.nix
index ef5e9acf6540..2892c7f1db8a 100644
--- a/pkgs/by-name/fu/furmark/package.nix
+++ b/pkgs/by-name/fu/furmark/package.nix
@@ -47,9 +47,7 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "furmark";
-  version =
-    versions.${stdenv.hostPlatform.system}
-      or (throw "Furmark is not available on ${stdenv.hostPlatform.system}");
+  version = versions.${stdenv.hostPlatform.system} or versions.x86_64-linux;
 
   src = fetchurl sources.${stdenv.hostPlatform.system};
 
