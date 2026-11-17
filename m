From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mail-tlsa-check-exporter: fix patch application
Date: Tue, 17 Nov 2026 09:37:25 +0000
Message-ID: <589423.patch.0b2ea8b2bb47@nixpkgs.nixlore.dev>
In-Reply-To: <589423@nixpkgs.nixlore.dev>
References: <589423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589423/commits/0b2ea8b2bb47b2172bf1685e936180cc3005b4c1
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Copying unconditionally from $src instead of the working directory means
patch applications are not honored.
---
 pkgs/by-name/ma/mail-tlsa-check-exporter/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ma/mail-tlsa-check-exporter/package.nix b/pkgs/by-name/ma/mail-tlsa-check-exporter/package.nix
index 4fd56bfa26f3..9e52030b83b6 100644
--- a/pkgs/by-name/ma/mail-tlsa-check-exporter/package.nix
+++ b/pkgs/by-name/ma/mail-tlsa-check-exporter/package.nix
@@ -34,7 +34,7 @@ stdenv.mkDerivation (finalAttrs: {
     runHook preInstall
 
     mkdir -p $out/libexec
-    cp $src/index.mjs $out/libexec
+    cp index.mjs $out/libexec
 
     makeWrapper ${lib.getExe nodejs} $out/bin/mail-tlsa-check-exporter \
       --append-flag $out/libexec/index.mjs
