From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/3]_lib/types:_fix_either_lazy_value_regression_in_?= =?utf-8?q?case_of_non-matching_v=E2=80=A6?=
Date: Sat, 30 Aug 2025 14:15:04 +0000
Message-ID: <438558.c3239296345@nixpkgs.nixlore.dev>
In-Reply-To: <438558@nixpkgs.nixlore.dev>
References: <438558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438558#issuecomment-3239296345
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@eclairevoyant wrote:
> EDIT: I missed that the `attrsOf` was missing. Actual fix for this module in #438619.

Thanks for that hint.  While I don't really understand the freeform system, from looking at https://github.com/NixOS/nixpkgs/blob/dfb2f12e899db4876308eba6d93455ab7da304cd/nixos/doc/manual/development/freeform-modules.section.md , this is likely the real problem here, and I support fixing this (instead of relaxing the option merge code).

@eclairevoyant wrote:
> I'd prefer to merge the actual fix rather than hide the type error.... but I hope you agree that the error message is not intuitive to read.

Maybe an expansion of the error message along the following diff might help (only superficially tested):

```diff
diff --git i/lib/types.nix w/lib/types.nix
index 6b51f9254a00..f3fcdcf8f106 100644
--- i/lib/types.nix
+++ w/lib/types.nix
@@ -1453,7 +1453,7 @@ let
                       headError = {
                         message = "The option `${showOption loc}` is neither a value of type `${t1.description}` nor `${t2.description}`, Definition values: ${showDefs defs}";
                       };
-                      value = abort "(t.merge.v2 defs).value must only be accessed when `.headError == null`. This is a bug in code that consumes a module system type.";
+                      value = abort "(t.merge.v2 defs).value must only be accessed when `.headError == null`. This is a bug in code that consumes a module system type.  Original error: \n${headError.message}";
                     };
               in
               checkedAndMerged;
```
