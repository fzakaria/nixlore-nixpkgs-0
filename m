From: "Dan Xin" <davinci42.cn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] rsshub: add update script
Date: Fri, 27 Feb 2026 11:44:17 +0000
Message-ID: <494785.patch.023b07bc3b1b@nixpkgs.nixlore.dev>
In-Reply-To: <494785@nixpkgs.nixlore.dev>
References: <494785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494785/commits/023b07bc3b1b34f486c28727d6ee8d1f34d9d38c
X-GitHub-Login: DaVinci42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rs/rsshub/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/rs/rsshub/package.nix b/pkgs/by-name/rs/rsshub/package.nix
index cf622baec21a..e4b3d4a6a132 100644
--- a/pkgs/by-name/rs/rsshub/package.nix
+++ b/pkgs/by-name/rs/rsshub/package.nix
@@ -8,6 +8,7 @@
   pnpmConfigHook,
   replaceVars,
   stdenv,
+  nix-update-script,
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "rsshub";
@@ -64,6 +65,8 @@ stdenv.mkDerivation (finalAttrs: {
       --append-flags "$out/lib/rsshub/dist/index.mjs"
   '';
 
+  passthru.updateScript = nix-update-script { extraArgs = [ "--version=branch=master" ]; };
+
   meta = {
     description = "RSS feed generator";
     longDescription = ''
