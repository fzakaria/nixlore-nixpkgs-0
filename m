From: "yvnth" <yashupress@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 018/100] ols: dev-2026-11 -> dev-2026-12
Date: Thu, 05 Feb 2026 16:51:41 +0000
Message-ID: <487343.patch.20e75048096c@nixpkgs.nixlore.dev>
In-Reply-To: <487343@nixpkgs.nixlore.dev>
References: <487343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487343/commits/20e75048096c1bfbc1270788e0ab3a3672bb1c26
X-GitHub-Login: wentasah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ol/ols/odin-2026-12-compat.patch | 33 -------------------
 pkgs/by-name/ol/ols/package.nix               |  8 ++---
 2 files changed, 2 insertions(+), 39 deletions(-)
 delete mode 100644 pkgs/by-name/ol/ols/odin-2026-12-compat.patch

diff --git a/pkgs/by-name/ol/ols/odin-2026-12-compat.patch b/pkgs/by-name/ol/ols/odin-2026-12-compat.patch
deleted file mode 100644
index 91a5e644d2cc..000000000000
--- a/pkgs/by-name/ol/ols/odin-2026-12-compat.patch
+++ /dev/null
@@ -1,33 +0,0 @@
-From ba761cd30c8f5759d3e112774f35814adebe690b Mon Sep 17 00:00:00 2001
-From: Brad Lewis <22850972+BradLewis@users.noreply.github.com>
-Date: Sun, 22 Nov 2026 10:28:42 +1100
-Subject: [PATCH] fix: unquote_string now returns an err not bool
-
-Upstream: https://github.com/DanielGavin/ols/commit/ba761cd30c8f5759d3e112774f35814adebe690b
-
---- a/src/server/layout.odin
-+++ b/src/server/layout.odin
-@@ -123,8 +123,8 @@ eval_const_int :: proc(
- 			if len(text) < 3 {
- 				return 0, false
- 			}
--			r, _, _, success := strconv.unquote_char(text[1:len(text) - 1], '\'')
--			return i64(r), success
-+			r, _, _, err := strconv.unquote_char(text[1:len(text) - 1], '\'')
-+			return i64(r), err == nil
- 		}
- 	case ^ast.Paren_Expr:
- 		return eval_const_int(ast_context, v.expr, depth + 1, locals)
---- a/src/server/when.odin
-+++ b/src/server/when.odin
-@@ -187,8 +187,8 @@ resolve_when_expr :: proc(
- 			return resolve_when_ident(when_expr_map, odin_expr.name)
- 		case ^ast.Basic_Lit:
- 			if odin_expr.tok.kind == .String {
--				s, _, unquoted := strconv.unquote_string(odin_expr.tok.text, context.temp_allocator)
--				return s, unquoted
-+				s, _, err := strconv.unquote_string(odin_expr.tok.text, context.temp_allocator)
-+				return s, err == nil
- 			}
- 			return resolve_when_ident(when_expr_map, odin_expr.tok.text)
- 		case ^ast.Implicit_Selector_Expr:
diff --git a/pkgs/by-name/ol/ols/package.nix b/pkgs/by-name/ol/ols/package.nix
index 3247142ea90d..9df3280e6f89 100644
--- a/pkgs/by-name/ol/ols/package.nix
+++ b/pkgs/by-name/ol/ols/package.nix
@@ -8,19 +8,15 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "ols";
-  version = "dev-2026-11";
+  version = "dev-2026-12";
 
   src = fetchFromGitHub {
     owner = "DanielGavin";
     repo = "ols";
     tag = finalAttrs.version;
-    hash = "sha256-D4Dpg9dQXb27zivEsgg/sjukfcfLaZC7XpCpNMMZoe8=";
+    hash = "sha256-sJmmpjAgw2+W3uBAcfOXyqaNmBX/vMIRmFdh3HkwJAM=";
   };
 
-  patches = [
-    ./odin-2026-12-compat.patch
-  ];
-
   postPatch = ''
     substituteInPlace build.sh \
       --replace-fail "-microarch:native" ""
