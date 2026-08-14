From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] libstemmer: tweak substitution
Date: Fri, 14 Aug 2026 15:40:35 +0000
Message-ID: <552689.patch.50d9364ebe5b@nixpkgs.nixlore.dev>
In-Reply-To: <552689@nixpkgs.nixlore.dev>
References: <552689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552689/commits/50d9364ebe5b66ba8ce86476e798399720f62f35
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

'./snowball' would also match 'STEMMING_DATA ?= ../snowball-data',
which doesn't seem appropriate.
---
 pkgs/by-name/li/libstemmer/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/libstemmer/package.nix b/pkgs/by-name/li/libstemmer/package.nix
index 2cbf6c6cf910..675bbd84b178 100644
--- a/pkgs/by-name/li/libstemmer/package.nix
+++ b/pkgs/by-name/li/libstemmer/package.nix
@@ -26,7 +26,7 @@ stdenv.mkDerivation (finalAttrs: {
   ''
   + lib.optionalString (!stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
     substituteInPlace GNUmakefile \
-      --replace './snowball' '${lib.getBin buildPackages.libstemmer}/bin/snowball'
+      --replace-fail './snowball ' '${lib.getExe' buildPackages.libstemmer "snowball"} '
   '';
 
   makeTarget = "libstemmer.a";
