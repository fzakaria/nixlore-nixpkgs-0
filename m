From: "Matt Sturgeon" <matt@sturgeon.me.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] buildPython*: remove stdenv arg in overrideStdenvCompat
Date: Fri, 12 Dec 2025 17:09:51 +0000
Message-ID: <470197.patch.a46c1c26a791@nixpkgs.nixlore.dev>
In-Reply-To: <470197@nixpkgs.nixlore.dev>
References: <470197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470197/commits/a46c1c26a791e2e9783971dabe70df8d4eec4ebf
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Avoid passing `stdenv` to the underlying function when it is already
handled in overrideStdenvCompat.

(cherry picked from commit 32ecc2256b1767d8126428d46918bd543971142f)
---
 pkgs/development/interpreters/python/python-packages-base.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/interpreters/python/python-packages-base.nix b/pkgs/development/interpreters/python/python-packages-base.nix
index 61cf3f2b941b..b6203ae0a0b0 100644
--- a/pkgs/development/interpreters/python/python-packages-base.nix
+++ b/pkgs/development/interpreters/python/python-packages-base.nix
@@ -51,7 +51,7 @@ let
         lib.warnIf (lib.oldestSupportedReleaseIsAtLeast 2511) ''
           Passing `stdenv` directly to `buildPythonPackage` or `buildPythonApplication` is deprecated. You should use their `.override` function instead, e.g:
             buildPythonPackage.override { stdenv = customStdenv; } { }
-        '' (f.override { inherit (args) stdenv; } args)
+        '' (f.override { inherit (args) stdenv; } (removeAttrs args [ "stdenv" ]))
       else
         f args
     )
