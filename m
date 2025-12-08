From: "Thomas Gebert" <thomas@gebert.app>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] use install command.
Date: Mon, 08 Dec 2025 06:01:12 +0000
Message-ID: <468885.patch.83c5aa896772@nixpkgs.nixlore.dev>
In-Reply-To: <468885@nixpkgs.nixlore.dev>
References: <468885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468885/commits/83c5aa896772d5fb7cc1361f52dabdf863f76083
X-GitHub-Login: Tombert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/commandbox/package.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/by-name/co/commandbox/package.nix b/pkgs/by-name/co/commandbox/package.nix
index 80e76422e726..4ff20c195d87 100644
--- a/pkgs/by-name/co/commandbox/package.nix
+++ b/pkgs/by-name/co/commandbox/package.nix
@@ -26,8 +26,7 @@ stdenvNoCC.mkDerivation rec {
   installPhase = ''
     runHook preInstall
 
-    mkdir -p $out/bin
-    cp box $out/bin/box
+    install -Dm755 box $out/bin/box
     chmod +x $out/bin/box
 
     # Ensure a JRE is in PATH; CommandBox requires Java 8+,
