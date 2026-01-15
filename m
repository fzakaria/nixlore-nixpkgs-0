From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildPython*: extend overrideStdenvCompat to fixed-point arguments
Date: Thu, 15 Jan 2026 12:06:13 +0000
Message-ID: <477208.rc2694126918@nixpkgs.nixlore.dev>
In-Reply-To: <477208.patch.de48b6a845e7@nixpkgs.nixlore.dev>
References: <477208@nixpkgs.nixlore.dev> <477208.patch.de48b6a845e7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477208#discussion_r2694126918
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/python-packages-base.nix b/pkgs/development/interpreters/python/python-packages-base.nix
> @@ -53,15 +53,28 @@ let
> [...]
>          args:
> -        if !(lib.isFunction args) && (args ? stdenv) then
> -          lib.warnIf (lib.oldestSupportedReleaseIsAtLeast 2511) ''
> +        let
> +          result = f args;
> +          applyMsgStdenvArg = lib.warnIf (lib.oldestSupportedReleaseIsAtLeast 2511) ''
>              ${
>                args.name or args.pname or "<unnamed>"

I observed this fails to find a name when specifying `stdenv` via fixpoint-args. Makes sense, as `args` in that scenario is a function, so we can't extract a `name` or `pname` attr.

I resolved that with this patch:
```patch
commit ff90863b81c129fb07d342056dd1dd5148f7976b
Author: Matt Sturgeon <matt@sturgeon.me.uk>
Date:   Thu Jan 15 11:36:29 2026 +0000

    buildPython*: include package name in fixpoint-args stdenv warning
    
    In the simple case we attempt to get a name from the input args, as this
    avoids evaluating the initial `result`.
    
    In the fixpoint-args scenario, this isn't possible. Therefore, we should
    extract the name from `result`.

diff --git a/pkgs/development/interpreters/python/python-packages-base.nix b/pkgs/development/interpreters/python/python-packages-base.nix
index 9537844d10a8..b62ec897de87 100644
--- a/pkgs/development/interpreters/python/python-packages-base.nix
+++ b/pkgs/development/interpreters/python/python-packages-base.nix
@@ -55,24 +55,27 @@ let
         args:
         let
           result = f args;
-          applyMsgStdenvArg = lib.warnIf (lib.oldestSupportedReleaseIsAtLeast 2511) ''
-            ${
-              args.name or args.pname or "<unnamed>"
-            }: Passing `stdenv` directly to `buildPythonPackage` or `buildPythonApplication` is deprecated. You should use their `.override` function instead, e.g:
-              buildPythonPackage.override { stdenv = customStdenv; } { }
-          '';
+          getName = x: x.pname or (lib.getName (x.name or "<unnamed>"));
+          applyMsgStdenvArg =
+            name:
+            lib.warnIf (lib.oldestSupportedReleaseIsAtLeast 2511) ''
+              ${name}: Passing `stdenv` directly to `buildPythonPackage` or `buildPythonApplication` is deprecated. You should use their `.override` function instead, e.g:
+                buildPythonPackage.override { stdenv = customStdenv; } { }
+            '';
         in
         if lib.isFunction args then
           if result ? __stdenvPythonCompat then
             # Less reliable, as constructing with the wrong `stdenv` might lead to evaluation errors in the package definition.
-            f'.override { stdenv = applyMsgStdenvArg result.__stdenvPythonCompat; } (
+            f'.override { stdenv = applyMsgStdenvArg (getName result) result.__stdenvPythonCompat; } (
               finalAttrs: removeAttrs (args finalAttrs) [ "stdenv" ]
             )
           else
             result
         else if args ? stdenv then
           # More reliable, but only works when args is not `(finalAttrs: { })`
-          f'.override { stdenv = applyMsgStdenvArg args.stdenv; } (removeAttrs args [ "stdenv" ])
+          f'.override { stdenv = applyMsgStdenvArg (getName args) args.stdenv; } (
+            removeAttrs args [ "stdenv" ]
+          )
         else
           result
       )
```
