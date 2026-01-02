From: "leona-ya" <leona-ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] treewide: use overlays to pass a custom stdenv to buildPythonPackage / bulidPythonApplication
Date: Fri, 02 Jan 2026 23:31:03 +0000
Message-ID: <476401.c3706472153@nixpkgs.nixlore.dev>
In-Reply-To: <476401@nixpkgs.nixlore.dev>
References: <476401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476401#issuecomment-3706472153
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I evaled nixpkgs locally with

```git
diff --git a/pkgs/development/interpreters/python/python-packages-base.nix b/pkgs/development/interpreters/python/python-packages-base.nix
index c513561ce6..94b7bc126b 100644
--- a/pkgs/development/interpreters/python/python-packages-base.nix
+++ b/pkgs/development/interpreters/python/python-packages-base.nix
@@ -51,7 +51,7 @@
         args:
         if !(lib.isFunction args) && (args ? stdenv) then
           lib.warnIf (lib.oldestSupportedReleaseIsAtLeast 2511) ''
-            Passing `stdenv` directly to `buildPythonPackage` or `buildPythonApplication` is deprecated. You should use their `.override` function instead, e.g:
+            ${args.pname}: Passing `stdenv` directly to `buildPythonPackage` or `buildPythonApplication` is deprecated. You should use their `.override` function instead, e.g:
               buildPythonPackage.override { stdenv = customStdenv; } { }
           '' (f'.override { inherit (args) stdenv; } (removeAttrs args [ "stdenv" ]))
         else
```

you may want to do something similar. Otherwise it's almost impossible to find the failures.
