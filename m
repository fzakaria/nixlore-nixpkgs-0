From: "Felix Zieger" <67903933+felixzieger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] bulwark: point Next.js runtime cache to /var/cache/bulwark
Date: Fri, 16 Oct 2026 15:13:41 +0000
Message-ID: <574870.patch.985470f4a7d6@nixpkgs.nixlore.dev>
In-Reply-To: <574870@nixpkgs.nixlore.dev>
References: <574870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574870/commits/985470f4a7d6660bfcb78feae167a4af7fbc0fe2
X-GitHub-Login: felixzieger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bu/bulwark/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/bu/bulwark/package.nix b/pkgs/by-name/bu/bulwark/package.nix
index 535a50344026..2bbff1039f2f 100644
--- a/pkgs/by-name/bu/bulwark/package.nix
+++ b/pkgs/by-name/bu/bulwark/package.nix
@@ -62,6 +62,7 @@ buildNpmPackage (finalAttrs: {
     cp -R .next/standalone/. $out/
     cp -R public $out/public
     cp -R .next/static $out/.next/static
+    ln -s /var/cache/bulwark $out/.next/cache
 
     makeWrapper ${nodejs}/bin/node $out/bin/bulwark \
       --add-flags "$out/server.js" \
