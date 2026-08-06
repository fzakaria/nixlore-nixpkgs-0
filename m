From: "Christopher Kaster" <me@atomicptr.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ols: dev-2026-06 -> dev-2026-08, temp fix for new asm syntax
Date: Thu, 06 Aug 2026 17:01:19 +0000
Message-ID: <549934.patch.26aaa04ce52b@nixpkgs.nixlore.dev>
In-Reply-To: <549934@nixpkgs.nixlore.dev>
References: <549934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549934/commits/26aaa04ce52bff9dbe70edafc8a3407236bed1bf
X-GitHub-Login: atomicptr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ol/ols/package.nix              |  8 ++++--
 pkgs/by-name/ol/ols/temp-fix-asm-syntax.diff | 27 ++++++++++++++++++++
 2 files changed, 33 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/by-name/ol/ols/temp-fix-asm-syntax.diff

diff --git a/pkgs/by-name/ol/ols/package.nix b/pkgs/by-name/ol/ols/package.nix
index b9650530bb2f..f111c3da209a 100644
--- a/pkgs/by-name/ol/ols/package.nix
+++ b/pkgs/by-name/ol/ols/package.nix
@@ -8,15 +8,19 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "ols";
-  version = "dev-2026-06";
+  version = "dev-2026-08";
 
   src = fetchFromGitHub {
     owner = "DanielGavin";
     repo = "ols";
     tag = finalAttrs.version;
-    hash = "sha256-BqLaPVntNzK5N3lffjn4umLhqSM0bOcAVgzk+f13BKM=";
+    hash = "sha256-dRMDb5RO0yCSOcLeDXk1nkAXaj1mqliuhktpKq4XwUI=";
   };
 
+  patches = [
+    ./temp-fix-asm-syntax.diff
+  ];
+
   postPatch = ''
     substituteInPlace build.sh \
       --replace-fail "-microarch:native" ""
diff --git a/pkgs/by-name/ol/ols/temp-fix-asm-syntax.diff b/pkgs/by-name/ol/ols/temp-fix-asm-syntax.diff
new file mode 100644
index 000000000000..9cca0e24209f
--- /dev/null
+++ b/pkgs/by-name/ol/ols/temp-fix-asm-syntax.diff
@@ -0,0 +1,27 @@
+diff --git a/src/odin/printer/visit.odin b/src/odin/printer/visit.odin
+index 8c22780f..144d8ba4 100644
+--- a/src/odin/printer/visit.odin
++++ b/src/odin/printer/visit.odin
+@@ -1464,19 +1464,9 @@ visit_expr :: proc(
+ 	document := empty()
+
+ 	#partial switch v in expr.derived {
+-	case ^ast.Inline_Asm_Expr:
+-		document = cons(text_token(p, v.tok), text("("), visit_exprs(p, v.param_types, {.Add_Comma}), text(")"))
+-		document = cons_with_opl(document, cons(text("-"), text(">")))
+-		document = cons_with_opl(document, visit_expr(p, v.return_type))
+-
+-		document = cons(
+-			document,
+-			text("{"),
+-			visit_expr(p, v.asm_string),
+-			text(","),
+-			visit_expr(p, v.constraints_string),
+-			text("}"),
+-		)
++	case ^ast.Asm_Template:
++		// TODO: new `asm` syntax support
++		document = text(p.src[v.pos.offset:v.end.offset])
+ 	case ^ast.Undef:
+ 		document = text("---")
+ 	case ^ast.Auto_Cast:
