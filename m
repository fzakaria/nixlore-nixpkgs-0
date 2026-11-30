From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] realrtcw: move env variable into env
Date: Mon, 30 Nov 2026 10:46:28 +0000
Message-ID: <595506.patch.567039010c17@nixpkgs.nixlore.dev>
In-Reply-To: <595506@nixpkgs.nixlore.dev>
References: <595506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595506/commits/567039010c17f6c314a0ff371532cc845c1c3da5
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

stdenv also exports this, but morally it belongs in env anyway.
---
 pkgs/by-name/re/realrtcw/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/re/realrtcw/package.nix b/pkgs/by-name/re/realrtcw/package.nix
index bc5cf642df6a..f64add5b3d61 100644
--- a/pkgs/by-name/re/realrtcw/package.nix
+++ b/pkgs/by-name/re/realrtcw/package.nix
@@ -48,7 +48,7 @@ stdenv.mkDerivation (finalAttrs: {
     libjpeg
   ];
 
-  NIX_LDFLAGS = "-lSDL3";
+  env.NIX_LDFLAGS = "-lSDL3";
 
   makeFlags = [
     "USE_INTERNAL_LIBS=0"
