From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: lib/types: either type doesn't fail on mismatching types (freeformType only)
Date: Sun, 31 Aug 2025 07:20:10 +0000
Message-ID: <438825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/438825
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Checking is not performed with `either` used in `feeformType`

> [!NOTE]
> If you are viewing this because of a warning/abort during module evaluation this very likely means
> That a module uses an ill-typed `freeformType` that falls under this category.
> If you are the maintainer of that module please consider fixing its `freeformType`
>

In fact no type performs `check` when beeing used as `freeformType` this is by design of `freeformType`
(cc @infinisil i am not sure if this intentional)

This issue is however only about documenting the problem of `types.either`, because this type is widely used in freeformType and people need to know how to use it properly in conjunction with freeformType

### Current messages, that indicate this exact problem:

1.  ```
    (t.merge.v2 defs).value must only be accessed when `.headError == null`. This is a bug in code that consumes a module system type.
    ```
2. ```
    evaluation warning: See https://github.com/NixOS/nixpkgs/issues/438825. If you are the maintainer of this module please fix the following issue:
    The option `services.printing.cups-pdf.instances.pdf.settings` is neither a value of type `signed integer or string or absolute path`   nor `package`, Definition values:
    - In `example.nix':
      {
        UserUMask = "0033"; 
      }
    ```
### Root cause and possible fix

Given a nixos module:
```nix
{
   freeformType = either string int;

   options.x = mkOption { ... }; 
}
```
When the user defines a value for any of the "freeformOptions", which is anything not having an explicit option.
```nix
{
   freeformType = either string int;
   options.x = mkOption { ... }; 

   config.foo = 12; # <- Has no option, so it is merged using 'freeformType'
}
```
The value `{ foo = 12; }`
Has type `attrsOf int` which doesnt match `int` nor `string`.

This fails to check, and behaves equivalent to `types.raw` (return the first definition, error if defined multiple times)

#### Fix: prefix the `freeformType` with `attrsOf`

In general freeformType should always be `attrsOf`
```diff
 {
-  freeformType = either string int;
+ freeformType = attrsOf (either string int);
   config.foo = 12;
 }
```
Alternatively a different type that is equivalent (type of attribute set) can be used.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/438825
