From: "Christopher Kaster" <me@atomicptr.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ols: dev-2026-08 -> dev-2026-10
Date: Wed, 14 Oct 2026 11:30:28 +0000
Message-ID: <573976.patch.d4ad14e0c461@nixpkgs.nixlore.dev>
In-Reply-To: <573976@nixpkgs.nixlore.dev>
References: <573976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573976/commits/d4ad14e0c4610052d834c2beb9ff3c8fdfc3ead0
X-GitHub-Login: atomicptr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ol/ols/package.nix              |  8 ++----
 pkgs/by-name/ol/ols/temp-fix-asm-syntax.diff | 27 --------------------
 2 files changed, 2 insertions(+), 33 deletions(-)
 delete mode 100644 pkgs/by-name/ol/ols/temp-fix-asm-syntax.diff

diff --git a/pkgs/by-name/ol/ols/package.nix b/pkgs/by-name/ol/ols/package.nix
index b5b0b7ad6818..ab325555be16 100644
--- a/pkgs/by-name/ol/ols/package.nix
+++ b/pkgs/by-name/ol/ols/package.nix
@@ -8,19 +8,15 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "ols";
-  version = "dev-2026-08";
+  version = "dev-2026-10";
 
   src = fetchFromGitHub {
     owner = "DanielGavin";
     repo = "ols";
     tag = finalAttrs.version;
-    hash = "sha256-dRMDb5RO0yCSOcLeDXk1nkAXaj1mqliuhktpKq4XwUI=";
+    hash = "sha256-tVg9g5aN4ovUElpDzTSLpTQUq3OEiYUaq3YO98ex8wA=";
   };
 
-  patches = [
-    ./temp-fix-asm-syntax.diff
-  ];
-
   postPatch = ''
     substituteInPlace build.sh \
       --replace-fail "-microarch:native" ""
diff --git a/pkgs/by-name/ol/ols/temp-fix-asm-syntax.diff b/pkgs/by-name/ol/ols/temp-fix-asm-syntax.diff
deleted file mode 100644
index 9cca0e24209f..000000000000
--- a/pkgs/by-name/ol/ols/temp-fix-asm-syntax.diff
+++ /dev/null
@@ -1,27 +0,0 @@
-diff --git a/src/odin/printer/visit.odin b/src/odin/printer/visit.odin
-index 8c22780f..144d8ba4 100644
---- a/src/odin/printer/visit.odin
-+++ b/src/odin/printer/visit.odin
-@@ -1464,19 +1464,9 @@ visit_expr :: proc(
- 	document := empty()
-
- 	#partial switch v in expr.derived {
--	case ^ast.Inline_Asm_Expr:
--		document = cons(text_token(p, v.tok), text("("), visit_exprs(p, v.param_types, {.Add_Comma}), text(")"))
--		document = cons_with_opl(document, cons(text("-"), text(">")))
--		document = cons_with_opl(document, visit_expr(p, v.return_type))
--
--		document = cons(
--			document,
--			text("{"),
--			visit_expr(p, v.asm_string),
--			text(","),
--			visit_expr(p, v.constraints_string),
--			text("}"),
--		)
-+	case ^ast.Asm_Template:
-+		// TODO: new `asm` syntax support
-+		document = text(p.src[v.pos.offset:v.end.offset])
- 	case ^ast.Undef:
- 		document = text("---")
- 	case ^ast.Auto_Cast:
