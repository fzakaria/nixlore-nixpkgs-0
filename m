From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Enhancement: Reduce the amount of attrs inherited in derivation builders to improve file positioning
Date: Mon, 09 Feb 2026 16:53:07 +0000
Message-ID: <488794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/488794
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the problem 

Many packages in https://search.nixos.org will take you to the files of their derivation builders, rather than the instantiation of the derivation itself. This is due to the heuristics of how file positioning works within Nix and Nixpkgs. 

1. Use the `pos` attr passed to `stdenv.mkDerivation`
2. `unsafeGetAttrPos "description" attrs.meta`
3. `unsafeGetAttrPos "version" attrs`
4. `unsafeGetAttrPos "name" attrs`

What does this mean in practice? It means that when one of those attributes is explicitly set, it may screw-up the positioning of the attrs. For example:

```nix
lib.extendMkDeriation {
  constructDrv = stdenv.mkDerivation;
  constructDrvArgs = finalAttrs: {
      pname,
      ...
    }: {
      inherit name;
      # ...
    };
}
```
The line `inherit name` can screw-up the positioning information as it resets the `unsafeGetAttrPos` to be the file and line that the `extendMkDerivation` implementation is created. There are operations that do not do this:

```nix
{
  a1,
}@args:
{ a2 = 2; } // args
```
The above example will not reset the positioning of `a1`, and will retain the information of where it was set initially.

```nix
{
  a1,
  ...,
}@args:
{ a2 = 2; } // (lib.filterAttrs (name: _: name = "a1") args
```
The above example also will not reset the positioning of `a1` in the resultant attr set.

## Proposed solution

Go through various builders and make them not inherit `name`, `description`, or `version`. In cases where this is impossible (for example, they have a default value) then set `pos` explicitly to an attribute that is not inherited. 

Bad pattern examples:
```nix
# Args
{
  description,
}:
# ... Implementation
meta = {
  inherit description;
};
# ...
```
```nix
# Args
{
  version,
}:
{
# ... Implementation
  inherit version;
# ...
}
```
```nix
# Args
{
  version,
}:
{
# ... Implementation
  inherit name;
# ...
}
```

Fixes:
```nix
# Args
{
  description,
}@args:
{
# ... Implementation
  meta = {
  } // lib.filterAttrs (name: _: name = "description") args.meta;
# ...
}
```
Pattern matching defaults complicate things.
```nix
# Args
{
  name ? "some-thing",
}@args:
{
  # Implementation...
} // (if args ? name then
  lib.filterAttrs (name: _: name = "name") args;
  else
  { inherit name; });
```

Known builders:

- [x] `makeSetupHook` #488813
- [x] `symlinkJoin` #488813
- [x] `linkFarm` #488813
- [ ] `requireFile`
- [x] `applyPatches` #488861
- [ ] `writeScriptBin`
- [ ] `writeTextFile`

### Notify maintainers

### I assert that this issue is relevant for Nixpkgs
- [x] I assert that this request is not already implemented in the latest [NixOS](https://nixos.org/manual/nixos/unstable/) or [Nixpkgs](https://nixos.org/manual/nixpkgs/unstable/) manuals.
- [x] I assert that this is not a [duplicate of an existing documentation issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%229.needs%3A+documentation%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
### Is this issue important to you?
Add a :+1: reaction to issues you find important.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/488794
