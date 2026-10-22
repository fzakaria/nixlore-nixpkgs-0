From: =?utf-8?q?=C3=A9clairevoyant?= <848000+eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sway: use binary wrapper
Date: Thu, 22 Oct 2026 03:59:47 +0000
Message-ID: <577179.patch.c4271660f002@nixpkgs.nixlore.dev>
In-Reply-To: <577179@nixpkgs.nixlore.dev>
References: <577179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577179/commits/c4271660f0022df8d866fc0bea3ae65783dbdad4
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sw/sway/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sw/sway/package.nix b/pkgs/by-name/sw/sway/package.nix
index a4494d9483cb..4bf07494a980 100644
--- a/pkgs/by-name/sw/sway/package.nix
+++ b/pkgs/by-name/sw/sway/package.nix
@@ -1,7 +1,7 @@
 {
   lib,
   sway-unwrapped,
-  makeWrapper,
+  makeBinaryWrapper,
   symlinkJoin,
   writeShellScriptBin,
   withBaseWrapper ? true,
@@ -58,7 +58,7 @@ symlinkJoin {
   paths = (optional withBaseWrapper baseWrapper) ++ [ sway ];
 
   strictDeps = false;
-  nativeBuildInputs = [ makeWrapper ] ++ (optional withGtkWrapper wrapGAppsHook3);
+  nativeBuildInputs = [ makeBinaryWrapper ] ++ (optional withGtkWrapper wrapGAppsHook3);
 
   buildInputs = optionals withGtkWrapper [
     gdk-pixbuf
