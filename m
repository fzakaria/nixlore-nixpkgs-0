From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/14] fswatch: enable strictDeps and structuredAttrs
Date: Fri, 11 Dec 2026 09:08:34 +0000
Message-ID: <600690.patch.7c9aacb9d5e0@nixpkgs.nixlore.dev>
In-Reply-To: <600690@nixpkgs.nixlore.dev>
References: <600690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600690/commits/7c9aacb9d5e005563ff5a284d10f8859e0886af6
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fs/fswatch/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/fs/fswatch/package.nix b/pkgs/by-name/fs/fswatch/package.nix
index 02da4ca135d5..5a2a0ecafe92 100644
--- a/pkgs/by-name/fs/fswatch/package.nix
+++ b/pkgs/by-name/fs/fswatch/package.nix
@@ -21,14 +21,17 @@ stdenv.mkDerivation (finalAttrs: {
     sha256 = "sha256-vzTegBbAgwscFuHbMKlXOmw6PuDRGeJiUciFxF55pKE=";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     autoreconfHook
     makeWrapper
+    texinfo # makeinfo
   ];
   buildInputs = [
     gettext
     libtool
-    texinfo
   ];
 
   enableParallelBuilding = true;
