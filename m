From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] n8n: mark broken on darwin
Date: Thu, 31 Jul 2025 00:14:48 +0000
Message-ID: <429713.patch.fca11e3def3d@nixpkgs.nixlore.dev>
In-Reply-To: <429713@nixpkgs.nixlore.dev>
References: <429713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429713/commits/fca11e3def3d7382154fa22bb009d89e8e22e43b
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/n8/n8n/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/n8/n8n/package.nix b/pkgs/by-name/n8/n8n/package.nix
index bc5b3d688792..3206a5e8fb0d 100644
--- a/pkgs/by-name/n8/n8n/package.nix
+++ b/pkgs/by-name/n8/n8n/package.nix
@@ -103,6 +103,9 @@ stdenv.mkDerivation (finalAttrs: {
   dontRewriteSymlinks = true;
 
   meta = {
+    # building @/n8n/chat with `pnpm run build` fails
+    # logs: https://github.com/NixOS/nixpkgs/pull/429198#issuecomment-3131585135
+    broken = stdenv.hostPlatform.isDarwin;
     description = "Free and source-available fair-code licensed workflow automation tool";
     longDescription = ''
       Free and source-available fair-code licensed workflow automation tool.
