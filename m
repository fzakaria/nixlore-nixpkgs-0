From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] matio: fix va_copy detection
Date: Fri, 27 Nov 2026 05:08:03 +0000
Message-ID: <593969.patch.6cc1a0c4c103@nixpkgs.nixlore.dev>
In-Reply-To: <593969@nixpkgs.nixlore.dev>
References: <593969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593969/commits/6cc1a0c4c103c9d3a125030fb81a2536921e65f1
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/ma/matio/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ma/matio/package.nix b/pkgs/by-name/ma/matio/package.nix
index df8dae915720..d4c7b5943a06 100644
--- a/pkgs/by-name/ma/matio/package.nix
+++ b/pkgs/by-name/ma/matio/package.nix
@@ -20,7 +20,7 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-i9O5R3BC7MAN1xwEdi+lhGjhTMzDL9jGgmwtoei8MQc=";
   };
 
-  configureFlags = [ "ac_cv_va_copy=1" ];
+  configureFlags = [ "ac_cv_va_copy=C99" ];
 
   nativeBuildInputs = [
     pkgconf
