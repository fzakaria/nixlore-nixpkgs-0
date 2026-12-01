From: "yvnth" <yashupress@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ols: patch compatibility with odin dev-2026-12
Date: Tue, 01 Dec 2026 12:11:39 +0000
Message-ID: <596083.patch.84c822414299@nixpkgs.nixlore.dev>
In-Reply-To: <596083@nixpkgs.nixlore.dev>
References: <596083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596083/commits/84c822414299a4539ba742f07cd6ba2bc8b51323
X-GitHub-Login: yvnth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ol/ols/odin-2026-12-compat.patch | 33 +++++++++++++++++++
 pkgs/by-name/ol/ols/package.nix               |  4 +++
 2 files changed, 37 insertions(+)
 create mode 100644 pkgs/by-name/ol/ols/odin-2026-12-compat.patch

diff --git a/pkgs/by-name/ol/ols/odin-2026-12-compat.patch b/pkgs/by-name/ol/ols/odin-2026-12-compat.patch
new file mode 100644
index 000000000000..91a5e644d2cc
--- /dev/null
+++ b/pkgs/by-name/ol/ols/odin-2026-12-compat.patch
@@ -0,0 +1,33 @@
+From ba761cd30c8f5759d3e112774f35814adebe690b Mon Sep 17 00:00:00 2001
+From: Brad Lewis <22850972+BradLewis@users.noreply.github.com>
+Date: Sun, 22 Nov 2026 10:28:42 +1100
+Subject: [PATCH] fix: unquote_string now returns an err not bool
+
+Upstream: https://github.com/DanielGavin/ols/commit/ba761cd30c8f5759d3e112774f35814adebe690b
+
+--- a/src/server/layout.odin
++++ b/src/server/layout.odin
+@@ -123,8 +123,8 @@ eval_const_int :: proc(
+ 			if len(text) < 3 {
+ 				return 0, false
+ 			}
+-			r, _, _, success := strconv.unquote_char(text[1:len(text) - 1], '\'')
+-			return i64(r), success
++			r, _, _, err := strconv.unquote_char(text[1:len(text) - 1], '\'')
++			return i64(r), err == nil
+ 		}
+ 	case ^ast.Paren_Expr:
+ 		return eval_const_int(ast_context, v.expr, depth + 1, locals)
+--- a/src/server/when.odin
++++ b/src/server/when.odin
+@@ -187,8 +187,8 @@ resolve_when_expr :: proc(
+ 			return resolve_when_ident(when_expr_map, odin_expr.name)
+ 		case ^ast.Basic_Lit:
+ 			if odin_expr.tok.kind == .String {
+-				s, _, unquoted := strconv.unquote_string(odin_expr.tok.text, context.temp_allocator)
+-				return s, unquoted
++				s, _, err := strconv.unquote_string(odin_expr.tok.text, context.temp_allocator)
++				return s, err == nil
+ 			}
+ 			return resolve_when_ident(when_expr_map, odin_expr.tok.text)
+ 		case ^ast.Implicit_Selector_Expr:
diff --git a/pkgs/by-name/ol/ols/package.nix b/pkgs/by-name/ol/ols/package.nix
index 98fb52307498..3247142ea90d 100644
--- a/pkgs/by-name/ol/ols/package.nix
+++ b/pkgs/by-name/ol/ols/package.nix
@@ -17,6 +17,10 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-D4Dpg9dQXb27zivEsgg/sjukfcfLaZC7XpCpNMMZoe8=";
   };
 
+  patches = [
+    ./odin-2026-12-compat.patch
+  ];
+
   postPatch = ''
     substituteInPlace build.sh \
       --replace-fail "-microarch:native" ""
