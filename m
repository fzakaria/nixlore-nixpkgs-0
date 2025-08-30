From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ci/treefmt: add nixf-diagnose
Date: Sat, 30 Aug 2025 12:31:04 +0000
Message-ID: <438559.rc2311924912@nixpkgs.nixlore.dev>
In-Reply-To: <438559.patch.91a8fee3aaf7@nixpkgs.nixlore.dev>
References: <438559@nixpkgs.nixlore.dev> <438559.patch.91a8fee3aaf7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438559#discussion_r2311924912
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/testing/network.nix b/nixos/lib/testing/network.nix
> @@ -104,9 +104,9 @@ let
> [...]
>              config.networking.primaryIPAddress != ""
>            ) "${config.networking.primaryIPAddress} ${hostnames}"
> -          + optionalString (config.networking.primaryIPv6Address != "") (
> -            "${config.networking.primaryIPv6Address} ${hostnames}"
> -          )
> +          + optionalString (
> +            config.networking.primaryIPv6Address != ""
> +          ) "${config.networking.primaryIPv6Address} ${hostnames}"

I'm a big fan of removing redundant parentheses. I believe it makes the intentional parentheses more meaningful when the reader _knows_ they are meaningful, and it reduces noise.

Although, we can see in _this_ example, that sometimes parentheses can be used to influence formatting (also seen in the `nixos/lib/systemd-lib.nix` example).

---

Another time where clarifying parentheses can be useful, is when applying an `or` expression as a function argument, or including an `or` expression as an item in a list literal.

Technically `foo bar.baz or null` is the same as `foo (bar.baz or null)` and the parentheses are redundant. However, since `or` is (the only?) example where having whitespace in an expression **doesn't** delimitate applied arguments, I think most readers find they add a lot of clarity in this very specific scenario.

The same is true for list literals, where `[ foo.bar or "baz" ]` is actually a singleton list (equivalent to `[ (foo.bar or "baz") ]`), despite many thinking it looks like a three item list due to the whitespace.

Note that unlike `or`, `?` _cannot_ be used without parentheses:

Details
```
nix-repl> [ {} ? foo ]
error: syntax error, unexpected '?'
       at «string»:1:6:
            1| [ {} ? foo ]
             |      ^

nix-repl> [ ({} ? foo) ]
[ false ]

nix-repl> [ {}.foo or null ]
[ null ]
```
---

Does the linting rule make an exception for clarifying `or` expressions? Or perhaps there may even be a linting rule to _enforce_ clarifying parentheses around `or` expressions applied as function arguments or list elements?

_(maybe this is more a question for upstream, or I should stop being lazy and go ~~RTFM~~ read the upstream docs)_
