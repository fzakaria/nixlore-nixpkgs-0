From: "winston" <hey@winston.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nu_scripts: don't install screenshots
Date: Sun, 02 Nov 2025 15:52:15 +0000
Message-ID: <457835.patch.573994db71f1@nixpkgs.nixlore.dev>
In-Reply-To: <457835@nixpkgs.nixlore.dev>
References: <457835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457835/commits/573994db71f1f11efe680da0ee51931bcd6b2bbc
X-GitHub-Login: nekowinston
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

removes the screenshot directory, saving 93MB, or ~85% pkg size
---
 pkgs/by-name/nu/nu_scripts/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/nu/nu_scripts/package.nix b/pkgs/by-name/nu/nu_scripts/package.nix
index bc12cbaf6c8d..87791850a2e2 100644
--- a/pkgs/by-name/nu/nu_scripts/package.nix
+++ b/pkgs/by-name/nu/nu_scripts/package.nix
@@ -21,6 +21,7 @@ stdenvNoCC.mkDerivation {
 
     mkdir -p $out/share/nu_scripts
     mv ./* $out/share/nu_scripts
+    rm -r $out/share/nu_scripts/themes/screenshots
 
     runHook postInstall
   '';
