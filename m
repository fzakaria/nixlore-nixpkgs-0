From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Document how to pass large values into derivations
Date: Tue, 26 May 2026 16:49:50 +0000
Message-ID: <524511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/524511
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


For context, `builtins.derivation` handles derivation attrs quite differently depending on whether `__structuredAttrs` is enabled.

When disabled, attrs are generally injected via environment variables unless `passAsFile` is used.

When enabled, most attrs are serialized into `NIX_ATTRS_JSON_FILE` and `NIX_ATTRS_SH_FILE`; they don't become environment variables. See [docs](https://nix.dev/manual/nix/2.34/store/derivation/#structured-attrs).

`NIX_ATTRS_SH_FILE` declares shell variable, _not_ exported environment variables. However, stdenv _does_ export variables from the `env` attrset as environment variables [here](https://github.com/NixOS/nixpkgs/blob/507c78db9f50b400f77556cc72b2c9095e5eb0fa/pkgs/stdenv/generic/setup.sh#L571-L577).

`NIX_ATTRS_SH_FILE` does not export environment variables; it initializes shell variables. Bash shell variables do not have a size limit.

Further, `ARG_MAX` / `MAX_ARG_STRLEN` issues arise when spawning a new process and passing large argv/env payloads. They do not apply to calling a shell builtin within the current shell process; `printf` is a bash builtin.

So if the replacement were `/usr/bin/printf` or another external command, then yes, this could run into exec-size limits. But `printf %s "$foo"` itself should not.

---

Aside: we should probably have a "passing large values into derivations" section in the nixpkgs manual and/or wiki and/or nix.dev. I'd be happy to review something along those lines.

_Originally posted by @MattSturgeon in https://github.com/NixOS/nixpkgs/issues/205690#issuecomment-4546367743_

---
GitHub: https://github.com/NixOS/nixpkgs/issues/524511
