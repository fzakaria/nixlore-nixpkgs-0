From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tree-sitter-grammars: enable __structuredAttrs
Date: Mon, 06 Jul 2026 15:45:13 +0000
Message-ID: <538991.patch.47f7109d73cf@nixpkgs.nixlore.dev>
In-Reply-To: <538991@nixpkgs.nixlore.dev>
References: <538991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538991/commits/47f7109d73cf814264f925736523ae2b5bde52e7
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* Move existing env variables into env and stringify them, as is required.
* `language` is used as an env variable by `jq`, so move it to env as well.
* Do not clobber `env` if it exists, but merge in these attributes.
---
 .../tr/tree-sitter/grammars/build-grammar.nix | 39 ++++++++++++-------
 1 file changed, 24 insertions(+), 15 deletions(-)

diff --git a/pkgs/by-name/tr/tree-sitter/grammars/build-grammar.nix b/pkgs/by-name/tr/tree-sitter/grammars/build-grammar.nix
index 598a14ff6ec3..177c031e1d62 100644
--- a/pkgs/by-name/tr/tree-sitter/grammars/build-grammar.nix
+++ b/pkgs/by-name/tr/tree-sitter/grammars/build-grammar.nix
@@ -37,21 +37,28 @@ stdenv.mkDerivation (
       tree-sitter
     ];
 
-    CFLAGS = [
-      "-Isrc"
-      # Match upstream `tree-sitter build --wasm`
-      (if isWasi then "-Os" else "-O2")
-    ]
-    ++ lib.optionals isWasi [
-      "-fvisibility=hidden"
-    ];
-    CXXFLAGS = [
-      "-Isrc"
-      (if isWasi then "-Os" else "-O2")
-    ]
-    ++ lib.optionals isWasi [
-      "-fvisibility=hidden"
-    ];
+    env = args.env or { } // {
+      CFLAGS = toString (
+        [
+          "-Isrc"
+          # Match upstream `tree-sitter build --wasm`
+          (if isWasi then "-Os" else "-O2")
+        ]
+        ++ lib.optionals isWasi [
+          "-fvisibility=hidden"
+        ]
+      );
+      CXXFLAGS = toString (
+        [
+          "-Isrc"
+          (if isWasi then "-Os" else "-O2")
+        ]
+        ++ lib.optionals isWasi [
+          "-fvisibility=hidden"
+        ]
+      );
+      inherit language;
+    };
 
     stripDebugList = [ "parser" ];
 
@@ -170,5 +177,7 @@ stdenv.mkDerivation (
     "generate"
     "excludeBrokenTreeSitterJson"
     "meta"
+    "language"
+    "env"
   ]
 )
