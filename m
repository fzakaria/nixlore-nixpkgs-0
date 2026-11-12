From: "Abdelhakim Qbaich" <abdelhakim@qbaich.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] klayout: symlink binary in Darwin for mainProgram
Date: Thu, 12 Nov 2026 19:43:12 +0000
Message-ID: <587335.patch.a2f554ad3470@nixpkgs.nixlore.dev>
In-Reply-To: <587335@nixpkgs.nixlore.dev>
References: <587335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587335/commits/a2f554ad3470845a7c8693b056b3578656fd2f99
X-GitHub-Login: abdelq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/kl/klayout/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/kl/klayout/package.nix b/pkgs/by-name/kl/klayout/package.nix
index c339141fc368..18ff850dc442 100644
--- a/pkgs/by-name/kl/klayout/package.nix
+++ b/pkgs/by-name/kl/klayout/package.nix
@@ -89,8 +89,9 @@ stdenv.mkDerivation (finalAttrs: {
       installBin $out/lib/klayout
     ''
     + lib.optionalString stdenv.hostPlatform.isDarwin ''
-      mkdir -p $out/Applications
+      mkdir -p $out/Applications $out/bin
       mv $out/lib/klayout.app $out/Applications/
+      ln -s $out/Applications/klayout.app/Contents/MacOS/klayout $out/bin/klayout
     '';
 
   preFixup = lib.optionalString stdenv.hostPlatform.isDarwin ''
