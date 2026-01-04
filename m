From: "Matt Sturgeon" <matt@sturgeon.me.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] buildPython*: include package name in stdenv warning
Date: Sun, 04 Jan 2026 19:40:39 +0000
Message-ID: <476931.patch.193be27bbfe7@nixpkgs.nixlore.dev>
In-Reply-To: <476931@nixpkgs.nixlore.dev>
References: <476931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476931/commits/193be27bbfe7a42f9c336935ef5b799b506572bc
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Leona Maroni <dev@leona.is>
---
 pkgs/development/interpreters/python/python-packages-base.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/interpreters/python/python-packages-base.nix b/pkgs/development/interpreters/python/python-packages-base.nix
index c513561ce6fb..5b78dd0861ab 100644
--- a/pkgs/development/interpreters/python/python-packages-base.nix
+++ b/pkgs/development/interpreters/python/python-packages-base.nix
@@ -51,7 +51,9 @@ let
         args:
         if !(lib.isFunction args) && (args ? stdenv) then
           lib.warnIf (lib.oldestSupportedReleaseIsAtLeast 2511) ''
-            Passing `stdenv` directly to `buildPythonPackage` or `buildPythonApplication` is deprecated. You should use their `.override` function instead, e.g:
+            ${
+              args.name or args.pname or "<unnamed>"
+            }: Passing `stdenv` directly to `buildPythonPackage` or `buildPythonApplication` is deprecated. You should use their `.override` function instead, e.g:
               buildPythonPackage.override { stdenv = customStdenv; } { }
           '' (f'.override { inherit (args) stdenv; } (removeAttrs args [ "stdenv" ]))
         else
