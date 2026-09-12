From: "Heitor Augusto" <44377258+HeitorAugustoLN@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] steel-language-server: use STEEL_SEARCH_PATHS instead of STEEL_HOME
Date: Sat, 12 Sep 2026 22:44:16 +0000
Message-ID: <562709.patch.d854f5436b8f@nixpkgs.nixlore.dev>
In-Reply-To: <562709@nixpkgs.nixlore.dev>
References: <562709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562709/commits/d854f5436b8f582fcd4cab3301ac8efd3fb48545
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/steel-language-server/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/st/steel-language-server/package.nix b/pkgs/by-name/st/steel-language-server/package.nix
index a00a1467e78e..bf38a130f847 100644
--- a/pkgs/by-name/st/steel-language-server/package.nix
+++ b/pkgs/by-name/st/steel-language-server/package.nix
@@ -27,7 +27,7 @@ rustPlatform.buildRustPackage {
   doCheck = false;
 
   postFixup = ''
-    wrapProgram $out/bin/steel-language-server --set-default STEEL_HOME "${steel}/lib/steel"
+    wrapProgram "$out/bin/steel-language-server" --prefix STEEL_SEARCH_PATHS : "${steel}/lib/steel/cogs"
   '';
 
   meta = steel.meta // {
