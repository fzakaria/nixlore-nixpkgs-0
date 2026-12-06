From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] xfconf: enable strictDeps and structuredAttrs
Date: Sun, 06 Dec 2026 14:54:32 +0000
Message-ID: <598331.patch.8a5140853700@nixpkgs.nixlore.dev>
In-Reply-To: <598331@nixpkgs.nixlore.dev>
References: <598331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598331/commits/8a514085370092a9b883358d8f80cd043169f96a
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xf/xfconf/package.nix | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/xf/xfconf/package.nix b/pkgs/by-name/xf/xfconf/package.nix
index f615ff2f9ab1..b25eeb2b9352 100644
--- a/pkgs/by-name/xf/xfconf/package.nix
+++ b/pkgs/by-name/xf/xfconf/package.nix
@@ -35,6 +35,9 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-U+Sk7ubBr1ZD1GLQXlxrx0NQdhV/WpVBbnLcc94Tjcw=";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     gettext
     perl
@@ -47,7 +50,12 @@ stdenv.mkDerivation (finalAttrs: {
     vala # vala bindings require GObject introspection
   ];
 
-  buildInputs = [ libxfce4util ];
+  buildInputs = [
+    libxfce4util
+  ]
+  ++ lib.optionals withIntrospection [
+    vala # For vapigen.pc and share/vala/Makefile.vapigen
+  ];
 
   propagatedBuildInputs = [ glib ];
 
