From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: lib:*recursive*: Mapping and filtering functions dont give enough control
Date: Tue, 30 Sep 2025 14:10:04 +0000
Message-ID: <447489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/447489
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As described already in this [PR](https://github.com/NixOS/nixpkgs/pull/395160#issuecomment-3279847134)

The current recurse** functions don't give enough control.

- mapAttrsRecursiveCond
- mapAttrsToListRecursiveCond 
  - Always collects primitives, always collects when recursion stops.

- collect
- collect' (not merged yet) 
  -  recursion always stops when collecting, Always recurses otherwise. (The second point means the user MUST collect to prevent unwanted recursion, and maybe filter in a second pass) 

There is no way to prevent / control this behavior due to a design mistake/limitation.

There are two orthogonal aspects controlling the flow: 

- `collecting` often also combined with `mapping` 
- `recursing` based on a `pred`

The problem is that in these functions we try to control two independent behaviors using one `pred`

For example:.

```nix
mapAttrsRecursiveCond
  # pred: Has access to some attribute set. But lacks the path context.
  (as: !(as ? "type" && as.type == "derivation")) 
  # map: Has access to both path and value
  (path: value: value.name) 
  attrs
```

This leads to usage limitations, when using the `recurse`/`collect` functions, one needs to decide which *two* of the presented drawbacks are acceptable.
If the use case required both or a combination of them, the use case cannot be covered and requires custom downstream crafting of something that should already be covered by a lib. function 

To resolve the problem one could imagine the following solution space:

## Use short op-codes

For example make the pred return an operation type as string or int, instead of a one dimensional bool.

| - | recurse | stop recurse |
| - | - | - |
| **collect** | "rc" | "c" |
| **don't collect** | "r" | null |

```nix
# Recurse and collect:
  (path: value: "rc"  )
# Only collect
   (path: value: "c"  ) 
# Only recurse
   (path: value: "r"  ) 
# No op
   (path: value: null  ) 
```

- Simple character comparison
- Avoids allocating complex attribute sets
- Extensible ? Questionable if needed, since it covers all logical cases.
- Less expressive than using longer string op-codes (`recurse`, `collect`, `recurseAndCollect`), but we are saving a bit of memory and string comparison operations.
- More complex that using one bool.

## Use two seperate functions `shouldCollect` and `shouldRecurse`

Cons: 
- Requires passing another argument

Pro:
- No op codes needed

## Use structured op-codes

Either: Same as above, just with attribute set describing the operation
Or: Same as above with opcode enum like `lib.op.RECURSE`, ... ( can probably be combined ) 

Cons: 
- Allocates an extra attrset for every step


Related PRs / issues:

- https://github.com/NixOS/nixpkgs/issues/237776 (collecting issue)
- https://github.com/NixOS/nixpkgs/pull/395160
- https://github.com/NixOS/nixpkgs/pull/342330

cc: @h7x4, @illdefined , @roberth , @infinisil

---
GitHub: https://github.com/NixOS/nixpkgs/issues/447489
