From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/18] browserpass: move env variable(s) into env for structuredAttrs
Date: Sat, 14 Feb 2026 12:44:08 +0000
Message-ID: <490379.patch.5b4c0603b1e7@nixpkgs.nixlore.dev>
In-Reply-To: <490379@nixpkgs.nixlore.dev>
References: <490379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490379/commits/5b4c0603b1e74033cf29607a175fa36a09c844c5
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/br/browserpass/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/br/browserpass/package.nix b/pkgs/by-name/br/browserpass/package.nix
index 3e7f17629ed2..24138be165e7 100644
--- a/pkgs/by-name/br/browserpass/package.nix
+++ b/pkgs/by-name/br/browserpass/package.nix
@@ -39,7 +39,7 @@ buildGoModule (finalAttrs: {
     sed -i -e 's/INSTALL =.*/INSTALL = install/' Makefile
   '';
 
-  DESTDIR = placeholder "out";
+  env.DESTDIR = placeholder "out";
 
   postConfigure = ''
     make configure
