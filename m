From: "TyceHerrman" <TyceHerrman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python3Packages.fastmcp-slim: Python 3.14 partial annotations are lost
Date: Mon, 17 Aug 2026 00:29:41 +0000
Message-ID: <553478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/553478
X-GitHub-Login: TyceHerrman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Nixpkgs version

- Unstable (26.11)

## Describe the bug

On Python 3.14, `python3Packages.fastmcp-slim` 3.4.7 loses the annotations of parameters that remain unbound on a `functools.partial`.

The full `fastmcp` derivation applies upstream fix [6be0ac8](https://github.com/PrefectHQ/fastmcp/commit/6be0ac8e15d35ff8f5121266855bc34c1158c9a1), but `fastmcp-slim` builds from a separate source tree without it. Python 3.14 returns `{}` from `get_type_hints(partial)`, so the unpatched `_resolve_param_hints()` never falls back to the wrapped function.

## Steps to reproduce

Save as `/tmp/fastmcp-slim-partial.py`:

```python
from functools import partial

from fastmcp.tools.function_tool import _resolve_param_hints


class Item:
    pass


async def base(prefix: str, items: list[Item]) -> str:
    return prefix

hints = _resolve_param_hints(partial(base, "bound"))
print(hints)
assert hints["items"] == list[Item]
assert "prefix" not in hints
```

```console
$ nix-shell -I nixpkgs=. \
    -p python314 python314Packages.fastmcp-slim python314Packages.anyio \
       python314Packages.mcp python314Packages.griffelib python314Packages.jsonref \
    --run 'python3.14 /tmp/fastmcp-slim-partial.py'
{}
KeyError: 'items'
```

## Expected behaviour

The result should include the unbound `items: list[Item]` annotation and omit the already-bound `prefix` parameter.

## Proposed fix

Apply [6be0ac8](https://github.com/PrefectHQ/fastmcp/commit/6be0ac8e15d35ff8f5121266855bc34c1158c9a1) to `fastmcp-slim`, rewriting the patch path relative to its `fastmcp_slim` source root. Retain the existing copy in `fastmcp`, whose pytest phase uses `fastmcp_slim` from its own unpacked source tree. Add the reproducer as a Python 3.14 install check.

## System metadata

```console
 - system: `"aarch64-darwin"`
 - host os: `Darwin 27.0.0, macOS 27.0`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Lix, like Nix) 2.95.2
System type: aarch64-darwin
Additional system types: x86_64-darwin
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /Users/tyceherrman/.config/nix/nix.conf:/Users/tyceherrman/.nix-profile/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/6kjlyswjg4br1hz1adpa2zkqr66865p0-lix-2.95.2/share`
 - nixpkgs: `/nix/store/y8rkcs5r55q7m68m89l2y9dnk0fchad6-source`
```

Reproduced against nixpkgs commit `a7b4b016f670f9f518a62cb23849cd8316b1bc71` with Python 3.14.7 and FastMCP 3.4.7.

## Notify maintainers

@GaetanLepage

---

**Note for maintainers:** Please tag this issue in your pull request description (i.e. `Resolves #ISSUE`).

## I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

## Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---

**Disclosure:** This issue was drafted with OpenAI Codex (GPT-5). I reviewed it and take responsibility for its contents.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/553478
