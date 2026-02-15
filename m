From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] pngcheck: use installBin from installShellFiles
Date: Sun, 15 Feb 2026 09:45:08 +0000
Message-ID: <490616.patch.0ea1418c09ac@nixpkgs.nixlore.dev>
In-Reply-To: <490616@nixpkgs.nixlore.dev>
References: <490616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490616/commits/0ea1418c09ac3aad921fca4a1ddacb2823ec69ef
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pn/pngcheck/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/pn/pngcheck/package.nix b/pkgs/by-name/pn/pngcheck/package.nix
index 161f1b800ecd..25f0e50bccf6 100644
--- a/pkgs/by-name/pn/pngcheck/package.nix
+++ b/pkgs/by-name/pn/pngcheck/package.nix
@@ -31,7 +31,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   installPhase = ''
     runHook preInstall
-    install -Dm555 -t $out/bin/ pngcheck
+    installBin pngcheck
     installManPage $pname.1
     runHook postInstall
   '';
