From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/8] woeusb: use --replace-fail in substitution
Date: Sun, 23 Nov 2025 10:36:40 +0000
Message-ID: <464221.patch.990e3c2e93d5@nixpkgs.nixlore.dev>
In-Reply-To: <464221@nixpkgs.nixlore.dev>
References: <464221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464221/commits/990e3c2e93d5e933548960e0a73282a591823acd
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wo/woeusb/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/wo/woeusb/package.nix b/pkgs/by-name/wo/woeusb/package.nix
index df120411f654..0478b5d5680e 100644
--- a/pkgs/by-name/wo/woeusb/package.nix
+++ b/pkgs/by-name/wo/woeusb/package.nix
@@ -40,7 +40,7 @@ stdenv.mkDerivation (finalAttrs: {
     # Emulate version smudge filter (see .gitattributes, .gitconfig).
     for file in sbin/woeusb share/man/man1/woeusb.1; do
       substituteInPlace "$file" \
-        --replace '@@WOEUSB_VERSION@@' '${finalAttrs.version}'
+        --replace-fail '@@WOEUSB_VERSION@@' '${finalAttrs.version}'
     done
   '';
 
