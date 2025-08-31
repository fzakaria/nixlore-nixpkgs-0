From: "yunfachi" <yunfachi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: lib/types: Incorrect `name` argument behavior in `lib.types.submoduleWith` when used in `lib.types.functionTo`
Date: Sun, 31 Aug 2025 14:43:22 +0000
Message-ID: <438933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/438933
X-GitHub-Login: yunfachi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Incorrect behavior of the `name` argument in `lib.types.submoduleWith`.

This is caused by `name` being the result of the expression `lib.last loc`, while `lib.types.functionTo` appends the string `"<function body>"` to the end of `loc`.

If this behavior is justified, for example, in `list.types.listOf`, which appends the string `"[definition ${toString n}-entry ${toString m}]"` to `loc`, which makes sense, then in the case of `lib.types.functionTo` used inside `lib.types.attrsWith` it is misleading.

---
```nix
{
  correct = lib.mkOption {
    default = { };
    type = submodule;
  };
  wrong = lib.mkOption {
    default = x: { };
    type = lib.types.functionTo submodule;
  };
};
# { correct = { name = "correct"; }; wrong = { name = "<function body>"; }; }
```
PoC: https://gist.github.com/yunfachi/921446d65c79088ed5b8689a88275e37

---

I see two possible solutions:

1. Do not append `"<function body>"` to `loc` in `lib.types.functionTo`. I think this solution is better than the second one, since `"<function body>"` looks out of place to me, even outside the context of `lib.types.submoduleWith`. I simply don't understand what purpose it serves.
2. Add an exception in `lib.types.submoduleWith`:
```nix
{ _module.args.name = last (filter (x: x != "<function body>") loc); }
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/438933
