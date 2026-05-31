From: "Shahar \"Dawn\" Or" <mightyiampresence@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] writers.writeNu: check using nushell's nu-check built-in
Date: Sun, 31 May 2026 16:37:42 +0000
Message-ID: <526412.patch.772d673fc0f7@nixpkgs.nixlore.dev>
In-Reply-To: <526412@nixpkgs.nixlore.dev>
References: <526412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526412/commits/772d673fc0f701bc1eda79ef9a3f79c78041ae33
X-GitHub-Login: mightyiam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's example usage:

```
nix-repl> :b writers.writeNu "foo" "'invalid"
error: Cannot build '/nix/store/l26q1c7i98rqib9q95ypblsy71wwc4qj-foo.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/bcg9sk0dd15cz7nmghncvlxnnpdzcbkp-foo
       Last 23 log lines:
       > Error: nu::parser::unclosed_delimiter
       >
       >   × Unclosed delimiter.
       >    ╭─[$path:3:8]
       >  2 │
       >  3 │ 'invalid
       >    · ┬      ┬
       >    · │      ╰── expected `'` here
       >    · ╰── unclosed — opens here (need `'`)
       >    ╰────
       >   help: Add a matching `'` to close this delimiter, or check that an earlier
       >         closer closed the wrong block.
       >
       > Error: nu::shell::error
       >
       >   × Failed to parse content
       >    ╭─[/nix/store/hsx72cxv6zflgwmmcy5ggf564py4pzm2-nu-check-wrapper:3:19]
       >  2 │
       >  3 │ def main [path] { nu-check --debug $path }
       >    ·                   ────┬───
       >    ·                       ╰── Found : Unclosed delimiter.
       >    ╰────
       >
       For full logs, run:
         nix log /nix/store/l26q1c7i98rqib9q95ypblsy71wwc4qj-foo.drv
error: Cannot build '/nix/store/kccz20mbiza9ckpwlawaxmnk10lp6rr4-foo.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/hya2ka1a3ffcp2wbm9sip89ha26940vq-foo
[2 built (2 failed)]
nix-repl>
```
---
 pkgs/build-support/writers/scripts.nix | 23 ++++++++++++++++++++---
 1 file changed, 20 insertions(+), 3 deletions(-)

diff --git a/pkgs/build-support/writers/scripts.nix b/pkgs/build-support/writers/scripts.nix
index a0cff4ab049b..091f4ebe38e8 100644
--- a/pkgs/build-support/writers/scripts.nix
+++ b/pkgs/build-support/writers/scripts.nix
@@ -857,6 +857,8 @@ rec {
 
     Can be called with or without extra arguments.
 
+    The contents of the script are checked using the `nu-check` built-in.
+
     # Examples
     :::{.example}
     ## `pkgs.writers.writeNu` without arguments
@@ -886,12 +888,27 @@ rec {
   */
   writeNu =
     name: argsOrScript:
+    let
+      # Separate the shebang from doc comments attached to `main`.
+      interpreter = "${lib.getExe pkgs.nushell} --no-config-file\n";
+
+      # The only tool that can serve this purpose seems to be the Nushell
+      # built-in `nu-check`. Since that is a built-in, a Nushell script that
+      # invokes it is created here and used as the check. `writeNu` is not
+      # used in the creation of this wrapper, because that would be infinitely
+      # recursive.
+      check = makeScriptWriter {
+        inherit interpreter;
+      } "nu-check-wrapper" "def main [path] { nu-check --debug $path }";
+    in
     if lib.isAttrs argsOrScript && !lib.isDerivation argsOrScript then
       makeScriptWriter (
-        argsOrScript
+        {
+          inherit check;
+        }
+        // argsOrScript
         // {
-          # Separate the shebang from doc comments attached to `main`.
-          interpreter = "${lib.getExe pkgs.nushell} --no-config-file\n";
+          inherit interpreter;
         }
       ) name
     else
