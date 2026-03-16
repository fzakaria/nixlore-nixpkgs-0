From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bpftrace: 0.24.2 -> 0.25.0
Date: Mon, 16 Mar 2026 07:20:53 +0000
Message-ID: <500268.rc2938582898@nixpkgs.nixlore.dev>
In-Reply-To: <500268.patch.77d48e8943ad@nixpkgs.nixlore.dev>
References: <500268@nixpkgs.nixlore.dev> <500268.patch.77d48e8943ad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500268#discussion_r2938582898
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/bpf.nix b/nixos/tests/bpf.nix
> @@ -34,12 +34,12 @@
> [...]
> -        "bpftrace -e 'kfunc:nft_trans_alloc_gfp { "
> -        "    printf(\"portid: %d\\n\", args->ctx->portid); "
> -        "} BEGIN { exit() }'"))
> +    print(machine.succeed(
> +        "  KFUNC=$(bpftrace -l 'kfunc:nft_trans_alloc*' | head -1); "
> +        "  test -n \"$KFUNC\" || KFUNC=$(bpftrace -l 'kfunc:nft_*' | head -1); "
> +        "  test -n \"$KFUNC\" && "
> +        "  bpftrace -e ''${KFUNC}' { printf(\"mod BTF ok\\\\n\"); } BEGIN { exit() }'; "

Hmm, the original test printf was intended to check that args-> resolution works.. If we dropped it we could just use a wildcard check (`bpftrace -e 'fentry:nft_trans_* {...`), but I'm a bit relunctant to drop it...

https://git.kernel.org/linus/3d95a2e016abab29ccb6f384576b2038e544a5a8 dropped nft_trans_alloc_gfp in v6.18 but we could use another function that is -hopefully- less likely to change..? How about nft_delchain? There's no guarantee it won't disappear eventually but that sounds a bit more stable to me... Or I guess we could just check if it works when listing args as something good enough, e.g. `bpftrace -lv 'kfunc:nft_*' | grep -q 'struct nft_ctx'`, but I'd feel better actually using it.

```suggestion
        "bpftrace -e 'fentry:nft_delchain { "
        "    printf(\"portid: %d\\n\", args->ctx->portid); "
        "} BEGIN { exit() }'"))
```
