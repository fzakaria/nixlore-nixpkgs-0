From: "Matt Sturgeon" <matt@sturgeon.me.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] buildPython*: handle passing `stdenv` to `overridePythonAttrs`
Date: Wed, 22 Oct 2025 02:49:05 +0000
Message-ID: <454428.patch.ae673c2c16d4@nixpkgs.nixlore.dev>
In-Reply-To: <454428@nixpkgs.nixlore.dev>
References: <454428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454428/commits/ae673c2c16d49880449ca73a1b9cf2bf96431809
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We already handle passing `stdenv` to `buildPythonPackage` and
`buildPythonApplication`, however it can also be passed to
`overridePythonAttrs`, which should have its own warning.
---
 .../python/python-packages-base.nix           | 20 ++++++++++++++++++-
 1 file changed, 19 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/interpreters/python/python-packages-base.nix b/pkgs/development/interpreters/python/python-packages-base.nix
index c2c71d6f184f..2f291bdbdb1e 100644
--- a/pkgs/development/interpreters/python/python-packages-base.nix
+++ b/pkgs/development/interpreters/python/python-packages-base.nix
@@ -24,7 +24,25 @@ let
       in
       result
       // {
-        overridePythonAttrs = newArgs: makeOverridablePythonPackage f (extendArgs newArgs);
+        overridePythonAttrs =
+          newArgs:
+          let
+            f' =
+              if !lib.isFunction newArgs && newArgs ? stdenv then
+                lib.warnIf (lib.oldestSupportedReleaseIsAtLeast 2511) ''
+                  Passing `stdenv` to `overridePythonAttrs` is deprecated. You should override the package's `buildPythonPackage` or `buildPythonApplication` function instead, e.g:
+                    <package>.override (prev: {
+                      buildPythonPackage = prev.buildPythonPackage.override {
+                        stdenv = customStdenv;
+                      };
+                    })
+                '' (f.override { inherit (newArgs) stdenv; })
+              else
+                f;
+            newArgs' =
+              if !lib.isFunction newArgs && newArgs ? stdenv then removeAttrs newArgs [ "stdenv" ] else newArgs;
+          in
+          makeOverridablePythonPackage f' (extendArgs newArgs');
         overrideAttrs =
           newArgs: makeOverridablePythonPackage (args: (f args).overrideAttrs newArgs) origArgs;
       }
