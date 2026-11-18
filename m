From: =?utf-8?q?=C2=B7=F0=90=91=91=F0=90=91=B4=F0=90=91=95=F0=90=91=91?= =?utf-8?q?=F0=90=91=A9=F0=90=91=A4?= <toastal@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] writers.writeCosh{,Bin}: init
Date: Wed, 18 Nov 2026 18:20:52 +0000
Message-ID: <590020.patch.cb88b4bce2f9@nixpkgs.nixlore.dev>
In-Reply-To: <590020@nixpkgs.nixlore.dev>
References: <590020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590020/commits/cb88b4bce2f9a677254d8687a98da8e061e4bf92
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/writers/scripts.nix | 120 +++++++++++++++++++++++++
 1 file changed, 120 insertions(+)

diff --git a/pkgs/build-support/writers/scripts.nix b/pkgs/build-support/writers/scripts.nix
index 091f4ebe38e8..7e2811d8e0e9 100644
--- a/pkgs/build-support/writers/scripts.nix
+++ b/pkgs/build-support/writers/scripts.nix
@@ -1451,4 +1451,124 @@ rec {
     at `$out/bin/<name>` (like `writeScriptBin`).
   */
   writeRscriptBin = name: writeRscript "/bin/${name}";
+
+  /**
+    Like writeScript but the first line is a shebang to cosh
+
+    Can be called with or without extra arguments.
+
+    # Examples
+    :::{.example}
+    ## `pkgs.writers.writeCosh` example without arguments
+
+    ```nix
+    writeCosh "example" ''
+      "𐑣𐑧𐑤𐑴, ·𐑯𐑦𐑒𐑕" println
+    ''
+    ```
+    :::
+
+    :::{.example}
+    ## `pkgs.writers.writeCosh` example with arguments
+
+    ```nix
+    writeCosh "example"
+      {
+        makeWrapperArgs = [
+          "--prefix" "PATH" ":" "${lib.makeBinPath [ pkgs.hello ]}"
+        ];
+      }
+      ''
+        hello exec; exit
+      ''
+
+    ```
+    :::
+
+    :::{.note}
+    The contents of the script are checked by compiling them to cosh bytecode &
+    a existence check. Pass `check = ""` to disable the check.
+    :::
+  */
+  writeCosh =
+    name: argsOrScript:
+    let
+      interpreter = lib.getExe pkgs.cosh;
+      check = writeDash "cosh-compile-check" ''
+        set -euf
+        checkfile="check.chc"
+        ${interpreter} -c -o "$checkfile" "$1"
+        [ -f "$checkfile" ]
+      '';
+    in
+    if lib.isAttrs argsOrScript && !lib.isDerivation argsOrScript then
+      makeScriptWriter ({ inherit interpreter check; } // argsOrScript) name
+    else
+      makeScriptWriter { inherit interpreter check; } name argsOrScript;
+
+  /**
+    Compiles cosh source code into cosh bytecode, then wraps the cosh
+    interpreter to call the resulting bytecode resulting in an executable.
+
+    # Examples
+    :::{.example}
+    ## `pkgs.writers.writeCoshBin` example without arguments
+
+    ```nix
+    writeCoshBin "example" ''
+      "𐑣𐑧𐑤𐑴, ·𐑯𐑦𐑒𐑕" println
+    ''
+    ```
+    :::
+
+    :::{.example}
+    ## `pkgs.writers.writeCoshBin` example with arguments
+
+    ```nix
+    writeCoshBin "example"
+      {
+        makeWrapperArgs = [
+          "--prefix" "PATH" ":" "${lib.makeBinPath [ pkgs.hello ]}"
+        ];
+      }
+      ''
+        hello exec; exit
+      ''
+    ```
+    :::
+  */
+  writeCoshBin =
+    name: argsOrScript:
+    let
+      interpreter = lib.getExe pkgs.cosh;
+      makeWrapperArgs = lib.optionals (lib.isAttrs argsOrScript && !lib.isDerivation argsOrScript) (
+        argsOrScript.makeWrapperArgs or [ ]
+      );
+      bytecode =
+        content:
+        let
+          env =
+            if types.str.check content then
+              {
+                inherit content;
+                passAsFile = [ "content" ];
+              }
+            else
+              { contentPath = content; };
+        in
+        pkgs.runCommandLocal "${name}.chc" env /* bash */ ''
+          set -euf
+          ${interpreter} -c -o "$out" "$contentPath"
+          [ -f "$out" ]
+        '';
+      writer =
+        content:
+        makeBinWriter {
+          compileScript = /* bash */ ''
+            makeWrapper ${interpreter} "$out" --add-flags "--bytecode ${bytecode content}"
+          '';
+          inherit makeWrapperArgs;
+        } "/bin/${name}" content;
+    in
+    if lib.isAttrs argsOrScript && !lib.isDerivation argsOrScript then writer else writer argsOrScript;
 }
