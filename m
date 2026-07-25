From: "Bas van den Wollenberg" <hi@bas.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ghostty: replace absolute paths in desktop file
Date: Sat, 25 Jul 2026 00:38:11 +0000
Message-ID: <545447.patch.76b525e22bda@nixpkgs.nixlore.dev>
In-Reply-To: <545447@nixpkgs.nixlore.dev>
References: <545447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545447/commits/76b525e22bdad739a6d5aa5c993219febc5018dc
X-GitHub-Login: brw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gh/ghostty/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/gh/ghostty/package.nix b/pkgs/by-name/gh/ghostty/package.nix
index b2a77b03e28b..9660829a8a80 100644
--- a/pkgs/by-name/gh/ghostty/package.nix
+++ b/pkgs/by-name/gh/ghostty/package.nix
@@ -149,6 +149,9 @@ stdenv.mkDerivation (finalAttrs: {
     ln -s $vim $out/share/vim-plugins
 
     remove-references-to -t ${finalAttrs.deps} $out/bin/.ghostty-wrapped
+
+    substituteInPlace $out/share/applications/com.mitchellh.ghostty.desktop \
+      --replace-fail "Exec=$out/bin/ghostty" "Exec=ghostty"
   '';
 
   nativeInstallCheckInputs = [
