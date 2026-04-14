From: "CobaltCause" <CobaltCause@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.modules: import attrsets with `.outPath` as paths
Date: Tue, 14 Apr 2026 19:28:53 +0000
Message-ID: <509749.c4246583926@nixpkgs.nixlore.dev>
In-Reply-To: <509749@nixpkgs.nixlore.dev>
References: <509749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509749#issuecomment-4246583926
X-GitHub-Login: CobaltCause
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe I am the aforementioned "someone". To clarify, the reason I suggested supporting `__toString` in addition to `outPath` is because the documentation of [`builtins.import`](https://docs.lix.systems/manual/lix/stable/language/builtins.html#builtins-import) says:

> The value *path* can be a path, a string, or an attribute set with an `__toString` attribute or a `outPath` attribute (as derivations or flake inputs typically have).

And it seems reasonable to want `imports` of NixOS modules to work analogously to `builtins.import`.

Also, if `__toString` and `outPath` are both present in an attrset, `builtins.import` (and `builtins.toString`) chooses `__toString`:

```
nix-repl> import { outPath = "foo"; __toString = _: "bar"; }
error:
       … while calling the 'import' builtin
         at «string»:1:1:
            1| import { outPath = "foo"; __toString = _: "bar"; }
             | ^

       … while realising the context of a path

       error: string 'bar' doesn't represent an absolute path
```

If the NixOS modules system only checks for `outPath` but `__toString` is also present, I would guess based on the diff here that `__toString` would be used instead, which IMO would be surprising behavior. Especially in cases where `__toString` was in use and `outPath` being set was merely incidental, removing `outPath` would break uses in `imports` despite the intended mechanism of `__toString` still being set.

That error message is definitely worse though, not sure what to do about that.
