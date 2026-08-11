From: "liberodark" <liberodark@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] furmark: fix eval on unsupported systems
Date: Tue, 11 Aug 2026 21:00:52 +0000
Message-ID: <551622.patch.e7a7e167ed79@nixpkgs.nixlore.dev>
In-Reply-To: <551622@nixpkgs.nixlore.dev>
References: <551622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551622/commits/e7a7e167ed790c14a40ec944bddff4dd2e39bf16
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 1e5a4ba362de62ee1f00b779ad25ab184bf699f8)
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
 
