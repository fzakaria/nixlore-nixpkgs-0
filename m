From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: lib/modules: attribute set lazyness differs from language
Date: Wed, 29 Oct 2025 13:37:17 +0000
Message-ID: <456724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/456724
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Errors are contained in the attribute name while the nix language is lazy in terms of attribute values.
I don't really understand why the module system (by design) eagerly needs to evaluate the value.

Because that means one cannot access the parent, if there is an error in a child, even if the child itself could defer throwing via native attribute-value lazyness.

Minimal reproducer
```nix
evalModules {
        modules = [
          {
            options.foo = mkOption {  };
          }
        ];
      };
```
Expected behavior:
```nix
# eval.config
{
  foo = <Error: The option `foo' was accessed but has no value defined. Try setting the option>
}
```
Actual behavior

Instead of just the *attribute-value* it seems the module system adds the error to the `name` of the attribute
```nix
# eval.config
<Error: The option `foo' was accessed but has no value defined. Try setting the option>
```
### Here are my notes, how the error propagates

`mergedValue` contains the error from `mergeDefinitions`  which propagates to config as follows:
```nix
# mergeDefinitions 
mergedValue =
      if isDefined then
        # .... elided
      else
        throw
          "The option `${showOption loc}' was accessed but has no value defined. Try setting the option.";
```
```nix
# evalOptionValue (simplified)
option.value = addErrorContext "while evaluating the option `${showOption loc}':" mergedValue;
```
```nix
# top-level
config = mapAttrsRecursiveCond (v: !isOption v) (_: v: v.value) options;
```
```
mapAttrsRecursiveCond =
    cond: f: set:
    let
      recurse =
        path:
        mapAttrs (
          name: value:
          # <- isAttrs value is eagerly checked !!
          if isAttrs value && cond value then recurse (path ++ [ name ]) value else f (path ++ [ name ]) value
        );
    in
    recurse [ ] set;
``

---
GitHub: https://github.com/NixOS/nixpkgs/issues/456724
