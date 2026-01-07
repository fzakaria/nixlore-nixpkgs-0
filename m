From: "Matt Sturgeon" <matt@sturgeon.me.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] buildPython*: overrideStdenvCompat: tweak warning indentation
Date: Wed, 07 Jan 2026 14:54:57 +0000
Message-ID: <477760.patch.100054af18eb@nixpkgs.nixlore.dev>
In-Reply-To: <477760@nixpkgs.nixlore.dev>
References: <477760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477760/commits/100054af18eb5ae2e1c9dc51970f5a4719a947df
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/python/python-packages-base.nix | 2 +-
 pkgs/test/eval/python-overriding.nix                          | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/interpreters/python/python-packages-base.nix b/pkgs/development/interpreters/python/python-packages-base.nix
index aeb5582e4c8b..0ff75c0a5966 100644
--- a/pkgs/development/interpreters/python/python-packages-base.nix
+++ b/pkgs/development/interpreters/python/python-packages-base.nix
@@ -76,7 +76,7 @@ let
               pos = attrs.__stdenvPythonCompatPos or (builtins.unsafeGetAttrPos attrName attrs);
               msg = [
                 "${name}: Passing `stdenv` directly to `buildPythonPackage` or `buildPythonApplication` is deprecated. You should use their `.override` function instead, e.g:"
-                "  buildPythonPackage.override { stdenv = customStdenv; } { }"
+                "    buildPythonPackage.override { stdenv = customStdenv; } { }"
               ]
               ++ lib.optionals (pos != null) [
                 "`stdenv` argument found at ${pos.file}:${toString pos.line}"
diff --git a/pkgs/test/eval/python-overriding.nix b/pkgs/test/eval/python-overriding.nix
index ce7e34941ca3..cdad0c71bae7 100644
--- a/pkgs/test/eval/python-overriding.nix
+++ b/pkgs/test/eval/python-overriding.nix
@@ -46,7 +46,7 @@ let
   stdenvDeprecationWarningPattern =
     lib.escapeRegex ''
       evaluation warning: python-package-stub: Passing `stdenv` directly to `buildPythonPackage` or `buildPythonApplication` is deprecated. You should use their `.override` function instead, e.g:
-                            buildPythonPackage.override { stdenv = customStdenv; } { }
+                              buildPythonPackage.override { stdenv = customStdenv; } { }
                           `stdenv` argument found at ${toString __curPos.file}:''
     + "[0-9]+\n";
 
