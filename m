From: "SkohTV" <contact@skoh.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] smplayer: add flag -Wno-error=unused-but-set-variable
Date: Thu, 01 Oct 2026 12:44:38 +0000
Message-ID: <569019.patch.c8a812be074e@nixpkgs.nixlore.dev>
In-Reply-To: <569019@nixpkgs.nixlore.dev>
References: <569019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569019/commits/c8a812be074e6f0f7f187b5c17e80296d8398338
X-GitHub-Login: SkohTV
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sm/smplayer/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/sm/smplayer/package.nix b/pkgs/by-name/sm/smplayer/package.nix
index c04611cab071..470d505ea197 100644
--- a/pkgs/by-name/sm/smplayer/package.nix
+++ b/pkgs/by-name/sm/smplayer/package.nix
@@ -26,10 +26,15 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [ qtscript ];
 
+  enableParallelBuilding = true;
+
   dontUseQmakeConfigure = true;
 
   makeFlags = [ "PREFIX=${placeholder "out"}" ];
 
+  # https://github.com/smplayer-dev/smplayer/issues/1318
+  env.NIX_CFLAGS_COMPILE = "-Wno-error=unused-but-set-variable";
+
   meta = {
     homepage = "https://www.smplayer.info";
     description = "Complete front-end for MPlayer";
