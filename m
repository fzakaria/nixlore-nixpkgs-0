From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] katvan: Add wrapGAppsHook for gtk file dialogs
Date: Sun, 11 Oct 2026 13:51:36 +0000
Message-ID: <572816.patch.d4063966d824@nixpkgs.nixlore.dev>
In-Reply-To: <572816@nixpkgs.nixlore.dev>
References: <572816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572816/commits/d4063966d8248cf3e1439bbe63fd7b1f274a48d2
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ka/katvan/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ka/katvan/package.nix b/pkgs/by-name/ka/katvan/package.nix
index 371d8880ca77..5aa00c4cae75 100644
--- a/pkgs/by-name/ka/katvan/package.nix
+++ b/pkgs/by-name/ka/katvan/package.nix
@@ -10,6 +10,7 @@
   rustPlatform,
   rustc,
   cargo,
+  wrapGAppsHook3,
 
   # buildInputs
   qt6,
@@ -66,6 +67,7 @@ stdenv.mkDerivation (finalAttrs: {
     (python3.withPackages (ps: [
       ps.mistletoe
     ]))
+    wrapGAppsHook3 # needed for file dialogs
   ];
 
   buildInputs = [
