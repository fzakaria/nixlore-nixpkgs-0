From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/9] fpart: enable strictDeps and structuredAttrs
Date: Fri, 11 Dec 2026 09:23:45 +0000
Message-ID: <600699.patch.3375e45e7363@nixpkgs.nixlore.dev>
In-Reply-To: <600699@nixpkgs.nixlore.dev>
References: <600699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600699/commits/3375e45e73635da7762853a04058f668e9b005ad
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fp/fpart/package.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/fp/fpart/package.nix b/pkgs/by-name/fp/fpart/package.nix
index 1284944439f8..e7fe444db995 100644
--- a/pkgs/by-name/fp/fpart/package.nix
+++ b/pkgs/by-name/fp/fpart/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   fetchFromGitHub,
   autoreconfHook,
+  bashNonInteractive,
   fts,
 }:
 
@@ -17,8 +18,13 @@ stdenv.mkDerivation (finalAttrs: {
     sha256 = "sha256-S+paRGjqALohSkm3kpbsiYiYZyC4WWL3ccTMX0FGhEg=";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
   nativeBuildInputs = [ autoreconfHook ];
-  buildInputs = [ fts ];
+  buildInputs = [
+    bashNonInteractive # Shebang of fpsync
+    fts
+  ];
 
   postInstall = ''
     sed "s|^FPART_BIN=.*|FPART_BIN=\"$out/bin/fpart\"|" \
