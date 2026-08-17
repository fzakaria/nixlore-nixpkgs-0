From: "ncaq" <ncaq@ncaq.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tree-sitter-grammars.tree-sitter-fsharp_signature: init at 0.3.0-unstable-2026-04-16
Date: Mon, 17 Aug 2026 07:47:37 +0000
Message-ID: <553562.patch.b1111e6664cb@nixpkgs.nixlore.dev>
In-Reply-To: <553562@nixpkgs.nixlore.dev>
References: <553562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553562/commits/b1111e6664cb387cef936e2fd75d39f6675c5784
X-GitHub-Login: ncaq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ionide/tree-sitter-fsharp is a monorepo that declares two grammars,
`fsharp` and `fsharp_signature` (the latter for `.fsi` files).
The existing `fsharp` entry only builds the former,
so the `fsharp_signature` parser was missing from nixpkgs.
As a result,
Emacs `treesit-grammars.with-all-grammars` lacked `libtree-sitter-fsharp-signature.so`,
which `fsharp-ts-mode` requires.

Add a `fsharp_signature` entry sharing the same source as `fsharp`.
`build-grammar.nix` selects the matching grammar from tree-sitter.json by attribute name,
and builds it from its own subdirectory.

Assisted-by: Claude Code (claude-fable-5)
---
 .../tr/tree-sitter/grammars/grammar-sources.nix     | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix b/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
index 7c35d166007d..b90039f78140 100644
--- a/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
+++ b/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
@@ -748,6 +748,19 @@
     };
   };
 
+  fsharp_signature = {
+    version = "0.3.0-unstable-2026-04-16";
+    url = "github:ionide/tree-sitter-fsharp";
+    rev = "5247c1197cb290fcaea0e0a793d32829c1396831";
+    hash = "sha256-ntcLDSt6BPF9PtASx221hwZhKl3yKKrzbEYQD/ghYxw=";
+    meta = {
+      license = lib.licenses.mit;
+      maintainers = with lib.maintainers; [
+        aciceri
+      ];
+    };
+  };
+
   fstar = {
     version = "0-unstable-2026-03-14";
     url = "github:sei40kr/tree-sitter-fstar";
