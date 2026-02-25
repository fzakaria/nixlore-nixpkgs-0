From: "Tom van Dijk" <18gatenmaker6@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] bazaar: add missing python deps
Date: Wed, 25 Feb 2026 02:44:13 +0000
Message-ID: <493892.patch.6e32e7fff657@nixpkgs.nixlore.dev>
In-Reply-To: <493892@nixpkgs.nixlore.dev>
References: <493892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493892/commits/6e32e7fff657423c6644e61ecb72ccd0eda39fc5
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/bazaar-org/bazaar/blob/307770fb3645390d1abd82627d56a3b6ffcc9f3f/scripts/countries.py
---
 pkgs/by-name/ba/bazaar/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/ba/bazaar/package.nix b/pkgs/by-name/ba/bazaar/package.nix
index 784d06ce4ccf..9a154f5a889d 100644
--- a/pkgs/by-name/ba/bazaar/package.nix
+++ b/pkgs/by-name/ba/bazaar/package.nix
@@ -5,6 +5,7 @@
   blueprint-compiler,
   desktop-file-utils,
   meson,
+  python3,
   ninja,
   pkg-config,
   wrapGAppsHook4,
@@ -49,6 +50,10 @@ stdenv.mkDerivation (finalAttrs: {
     ninja
     pkg-config
     wrapGAppsHook4
+    (python3.withPackages (p: [
+      p.babel
+      p.pygobject3
+    ]))
   ];
 
   buildInputs = [
