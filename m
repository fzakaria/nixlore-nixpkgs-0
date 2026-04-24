From: "Lorenzo Rizzotti" <Lore.rizzotti@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] brave-origin-stable: fix icon
Date: Fri, 24 Apr 2026 18:46:48 +0000
Message-ID: <513143.patch.d75790057cea@nixpkgs.nixlore.dev>
In-Reply-To: <513143@nixpkgs.nixlore.dev>
References: <513143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513143/commits/d75790057ceacaa5770ee20d2537241fcf7f7df3
X-GitHub-Login: Dreaming-Codes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Gergő Gutyina <gutyina.gergo.2@gmail.com>
---
 pkgs/applications/networking/browsers/brave/make-brave.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/browsers/brave/make-brave.nix b/pkgs/applications/networking/browsers/brave/make-brave.nix
index 3051475bcca4..046775f715f2 100644
--- a/pkgs/applications/networking/browsers/brave/make-brave.nix
+++ b/pkgs/applications/networking/browsers/brave/make-brave.nix
@@ -157,8 +157,7 @@ let
   # Upstream Exec= target in .desktop files (replaced with our wrapper).
   # browser-stable uniquely uses "brave-browser-stable" rather than the plain
   # filename stem; every other combination matches `fileBase`.
-  upstreamBin =
-    if flavor == "browser" && channel == "stable" then "brave-browser-stable" else fileBase;
+  upstreamBin = if channel == "stable" then "brave-${flavor}-stable" else fileBase;
   # Upstream icon filename suffix ("_beta", "_nightly", or empty).
   iconSuffix = if channel == "stable" then "" else "_${channel}";
 
