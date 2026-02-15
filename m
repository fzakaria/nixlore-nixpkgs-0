From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] lgpio: use --replace-fail in substitution
Date: Sun, 15 Feb 2026 12:37:25 +0000
Message-ID: <490653.patch.81ec7a5e0c94@nixpkgs.nixlore.dev>
In-Reply-To: <490653@nixpkgs.nixlore.dev>
References: <490653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490653/commits/81ec7a5e0c94396cc9fe704059f562c7019add28
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lg/lgpio/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/lg/lgpio/package.nix b/pkgs/by-name/lg/lgpio/package.nix
index fabb0d2aea7c..f435aef403aa 100644
--- a/pkgs/by-name/lg/lgpio/package.nix
+++ b/pkgs/by-name/lg/lgpio/package.nix
@@ -44,7 +44,7 @@ mkDerivation (finalAttrs: {
   # Emulate ldconfig when building the C API
   postConfigure = lib.optionalString (pyProject == "") ''
     substituteInPlace Makefile \
-      --replace ldconfig 'echo ldconfig'
+      --replace-fail ldconfig 'echo ldconfig'
   '';
 
   preBuild = lib.optionalString (pyProject == "PY_LGPIO") ''
