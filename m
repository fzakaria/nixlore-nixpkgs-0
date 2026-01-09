From: "Marcin Serwin" <marcin@serwin.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] flashrom: disable werror
Date: Fri, 09 Jan 2026 20:02:56 +0000
Message-ID: <478507.patch.d0a04f6fc0a6@nixpkgs.nixlore.dev>
In-Reply-To: <478507@nixpkgs.nixlore.dev>
References: <478507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478507/commits/d0a04f6fc0a6f4ef0becdc00baaa6bbec98655b6
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Related to: https://github.com/NixOS/nixpkgs/pull/467954
---
 pkgs/by-name/fl/flashrom/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/fl/flashrom/package.nix b/pkgs/by-name/fl/flashrom/package.nix
index 936c536ac226..bce0af5e1847 100644
--- a/pkgs/by-name/fl/flashrom/package.nix
+++ b/pkgs/by-name/fl/flashrom/package.nix
@@ -56,6 +56,7 @@ stdenv.mkDerivation (finalAttrs: {
   '';
 
   mesonFlags = [
+    (lib.mesonBool "werror" false)
     (lib.mesonOption "programmer" "auto")
     (lib.mesonEnable "man-pages" true)
     (lib.mesonEnable "tests" (!stdenv.buildPlatform.isDarwin))
