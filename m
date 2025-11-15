From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: clean up 'meta = with' pattern
Date: Sat, 15 Nov 2025 06:32:49 +0000
Message-ID: <443046.c3536101781@nixpkgs.nixlore.dev>
In-Reply-To: <443046@nixpkgs.nixlore.dev>
References: <443046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443046#issuecomment-3536101781
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Using https://github.com/booxter/nixpkgs-meta-checker on this PR:

```
$ ./diff_all_meta.sh pre post
== Diffing x86_64-linux ==
* sunvox changed
    - platforms: ["aarch64-darwin", "aarch64-linux", "armv7l-linux", "i686-linux", "x86_64-darwin", "x86_64-linux"]
    + platforms: ["aarch", "aarch64", "all", "arm", "armv7", "bigEndian", "cygwin", "darwin", "embedded", "freebsd", "genode", "gnu", "i686", "illumos", "js", "linux", "littleEndian", "loongarch64", "m68k", "microblaze", "mips", "mmix", "netbsd", "none", "openbsd", "or1k", "power", "redox", "riscv", "riscv32", "riscv64", "rx", "s390", "s390x", "unix", "vc4", "wasi", "windows", "x86", "x86_64"]
    - unsupported: false
    + unsupported: true

== Diffing x86_64-darwin ==
* sunvox changed
    - platforms: ["aarch64-darwin", "aarch64-linux", "armv7l-linux", "i686-linux", "x86_64-darwin", "x86_64-linux"]
    + platforms: ["aarch", "aarch64", "all", "arm", "armv7", "bigEndian", "cygwin", "darwin", "embedded", "freebsd", "genode", "gnu", "i686", "illumos", "js", "linux", "littleEndian", "loongarch64", "m68k", "microblaze", "mips", "mmix", "netbsd", "none", "openbsd", "or1k", "power", "redox", "riscv", "riscv32", "riscv64", "rx", "s390", "s390x", "unix", "vc4", "wasi", "windows", "x86", "x86_64"]
    - unsupported: false
    + unsupported: true

== Diffing aarch64-linux ==
* sunvox changed
    - platforms: ["aarch64-darwin", "aarch64-linux", "armv7l-linux", "i686-linux", "x86_64-darwin", "x86_64-linux"]
    + platforms: ["aarch", "aarch64", "all", "arm", "armv7", "bigEndian", "cygwin", "darwin", "embedded", "freebsd", "genode", "gnu", "i686", "illumos", "js", "linux", "littleEndian", "loongarch64", "m68k", "microblaze", "mips", "mmix", "netbsd", "none", "openbsd", "or1k", "power", "redox", "riscv", "riscv32", "riscv64", "rx", "s390", "s390x", "unix", "vc4", "wasi", "windows", "x86", "x86_64"]
    - unsupported: false
    + unsupported: true

== Diffing aarch64-darwin ==
* sunvox changed
    - platforms: ["aarch64-darwin", "aarch64-linux", "armv7l-linux", "i686-linux", "x86_64-darwin", "x86_64-linux"]
    + platforms: ["aarch", "aarch64", "all", "arm", "armv7", "bigEndian", "cygwin", "darwin", "embedded", "freebsd", "genode", "gnu", "i686", "illumos", "js", "linux", "littleEndian", "loongarch64", "m68k", "microblaze", "mips", "mmix", "netbsd", "none", "openbsd", "or1k", "power", "redox", "riscv", "riscv32", "riscv64", "rx", "s390", "s390x", "unix", "vc4", "wasi", "windows", "x86", "x86_64"]
    - unsupported: false
    + unsupported: true
```

So `sunvox` is the only affected package in the whole tree.

---

UPD: nevermind below, I solved it [here](https://github.com/technowledgy/refactor-tractor/pull/15/commits/c44cb2c564ef65c98f99e71387233d4413d27731).

I am not sure how to make `ast-grep` behave here. We would need to make it NOT apply the rule if it's inside a `let` that defines the target symbol.

I tried the following but it fails for some reason:

```diff
diff --git a/rules/prefix-meta-lib.yml b/rules/prefix-meta-lib.yml
index e8569b7..ef5cbe9 100644
--- a/rules/prefix-meta-lib.yml
+++ b/rules/prefix-meta-lib.yml
@@ -4,7 +4,8 @@ language: nix
 rule:
   pattern: maintainers
   kind: identifier
-  inside:
+  all:
+  - inside:
       # variable_expression is a non-prefixed occurence of "maintainers"
       kind: variable_expression
       inside:
@@ -26,6 +27,14 @@ rule:
               has:
                 field: environment
                 regex: ^lib$
+  - not:
+      inside:
+        kind: let_expression
+        has:
+          kind: binding
+          has:
+            field: attrpath
+            regex: ^maintainers$
 
 fix: lib.maintainers
 
diff --git a/tests/prefix-meta-lib.yml b/tests/prefix-meta-lib.yml
index 6e886b3..7d45130 100644
--- a/tests/prefix-meta-lib.yml
+++ b/tests/prefix-meta-lib.yml
@@ -26,6 +26,15 @@ valid:
       maintainers = with maintainers; [];
     };
   }
+# Should not match with `let` binding
+- |
+  let
+    maintainers = [ "alice" "bob" ];
+  in {
+    meta = with lib; {
+      maintainers = maintainers;
+    };
+  }
 invalid:
 - |
   {
```

If you have ideas how to bend `ast-grep`, let me know. @wolfgangwalther 

---

Treesitter AST tree for the above test example, for reference:

```
(source_code ; [0, 0] - [7, 0]
  expression: (let_expression ; [0, 0] - [6, 1]
    (binding_set ; [1, 2] - [1, 34]
      binding: (binding ; [1, 2] - [1, 34]
        attrpath: (attrpath ; [1, 2] - [1, 13]
          attr: (identifier)) ; [1, 2] - [1, 13]
        expression: (list_expression ; [1, 16] - [1, 33]
          element: (string_expression ; [1, 18] - [1, 25]
            (string_fragment)) ; [1, 19] - [1, 24]
          element: (string_expression ; [1, 26] - [1, 31]
            (string_fragment))))) ; [1, 27] - [1, 30]
    body: (attrset_expression ; [2, 3] - [6, 1]
      (binding_set ; [3, 2] - [5, 4]
        binding: (binding ; [3, 2] - [5, 4]
          attrpath: (attrpath ; [3, 2] - [3, 6]
            attr: (identifier)) ; [3, 2] - [3, 6]
          expression: (with_expression ; [3, 9] - [5, 3]
            environment: (variable_expression ; [3, 14] - [3, 17]
              name: (identifier)) ; [3, 14] - [3, 17]
            body: (attrset_expression ; [3, 19] - [5, 3]
              (binding_set ; [4, 4] - [4, 33]
                binding: (binding ; [4, 4] - [4, 33]
                  attrpath: (attrpath ; [4, 4] - [4, 15]
                    attr: (identifier)) ; [4, 4] - [4, 15]
                  expression: (apply_expression ; [4, 18] - [4, 32]
                    function: (variable_expression ; [4, 18] - [4, 20]
                      name: (identifier)) ; [4, 18] - [4, 20]
                    argument: (variable_expression ; [4, 21] - [4, 32]
                      name: (identifier)))))))))))) ; [4, 21] - [4, 32]
```
