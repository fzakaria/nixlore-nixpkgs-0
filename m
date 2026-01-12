From: "Profpatsch" <mail@profpatsch.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] pkgs/build-support/writers: init buildGo binary writer
Date: Mon, 12 Jan 2026 18:29:44 +0000
Message-ID: <479442.patch.8cb0b45ee07a@nixpkgs.nixlore.dev>
In-Reply-To: <479442@nixpkgs.nixlore.dev>
References: <479442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479442/commits/8cb0b45ee07a4e6cdf2909ec1cb68e15c01f68bc
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A simple binary writer for go scripts.
Follows the setup of the other writers.

No support for third-party dependencies yet, only go stdlib.
---
 pkgs/build-support/writers/scripts.nix | 64 ++++++++++++++++++++++++++
 1 file changed, 64 insertions(+)

diff --git a/pkgs/build-support/writers/scripts.nix b/pkgs/build-support/writers/scripts.nix
index 8f2110bdfa58..e9e0aacc5897 100644
--- a/pkgs/build-support/writers/scripts.nix
+++ b/pkgs/build-support/writers/scripts.nix
@@ -788,6 +788,70 @@ rec {
   */
   writeHaskellBin = name: writeHaskell "/bin/${name}";
 
+  /**
+    writeGo takes a name, an attrset with optional configuration,
+    and some Go source code, returning an executable.
+
+    Currently only supports stdlib-only Go programs.
+
+    # Inputs
+
+    `name`
+
+    : 1\. Function argument
+
+    `attrs`
+
+    : 2\. Function argument
+
+    `go` (Optional, Default: pkgs.go)
+
+    : The Go compiler to use (must be executable on build system)
+
+    # Examples
+    :::{.example}
+    ## `pkgs.writers.writeGo` usage example
+
+    ```nix
+    writeGo "hello-go" {} ''
+      package main
+
+      import "fmt"
+
+      func main() {
+          fmt.Println("Hello, World!")
+      }
+    ''
+    ```
+    :::
+
+    # Future Extensions
+
+    The attrs parameter may support in the future:
+    - `goArgs`: Additional compiler arguments
+    - `packages`: External Go packages
+    - `makeWrapperArgs`: Wrapper arguments
+    - `strip`: Whether to strip the binary
+  */
+  writeGo =
+    name:
+    {
+      go ? pkgs.go,
+    }:
+    makeBinWriter {
+      compileScript = ''
+        cp $contentPath tmp.go
+        export HOME=$TMPDIR
+        ${go}/bin/go build -o $out tmp.go
+      '';
+      makeWrapperArgs = [ ];
+    } name;
+
+  /**
+    writeGoBin takes the same arguments as writeGo but outputs a directory (like writeScriptBin)
+  */
+  writeGoBin = name: writeGo "/bin/${name}";
+
   /**
     writeNim takes a name, an attrset with an optional Nim compiler, and some
     Nim source code, returning an executable.
