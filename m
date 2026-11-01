From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] sil: use --replace-fail
Date: Sun, 01 Nov 2026 18:14:33 +0000
Message-ID: <581868.patch.69770aaa6980@nixpkgs.nixlore.dev>
In-Reply-To: <581868@nixpkgs.nixlore.dev>
References: <581868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581868/commits/69770aaa6980b7a73f15a5fed146c06bd444afd0
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/si/sil/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/si/sil/package.nix b/pkgs/by-name/si/sil/package.nix
index 94025ea419fe..4c3926e22ac8 100644
--- a/pkgs/by-name/si/sil/package.nix
+++ b/pkgs/by-name/si/sil/package.nix
@@ -50,7 +50,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   postPatch = ''
     # Allow usage of ANGBAND_PATH
-    substituteInPlace config.h --replace "#define FIXED_PATHS" ""
+    substituteInPlace config.h --replace-fail "#define FIXED_PATHS" ""
   '';
 
   buildFlags = [ "LIBS=-lXaw -lXext -lSM -lICE -lXmu -lXt -lX11 -lncurses" ];
