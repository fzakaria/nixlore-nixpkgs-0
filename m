From: "LongDarkTunnel" <LongDarkTunnel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: distrobox: `distrobox create` behaves differently from `distrobox-create`
Date: Thu, 08 Jan 2026 18:33:55 +0000
Message-ID: <478154.c3725144245@nixpkgs.nixlore.dev>
In-Reply-To: <478154@nixpkgs.nixlore.dev>
References: <478154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/478154#issuecomment-3725144245
X-GitHub-Login: LongDarkTunnel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This regression seems to be introduced with https://github.com/NixOS/nixpkgs/commit/7a5334bc3e835c9884c97729602cbfb1b049644e, which applies a `wrapProgram` on top of the `distrobox` script. On my machine the wrapping result looks like:
```
$ bat `which distrobox`
File: /etc/profiles/per-user/LDT/bin/distrobox
# -- snip --
   8 │ exec -a "$0" "/nix/store/5xmvdwa7cyaq2n5psqw98k8prv6hxdrr-distrobox-1.8.2.2/bin/.distrobox-wrapped"  "$@"
```

It can be seen that the wrapping script `distrobox` tries to pass `$0` to the wrapped upstream script `.distrobox-wrapped`, which ignores the passed `$0` because it has a [shebang line](https://github.com/89luca89/distrobox/blob/ecbf27e880fb60f61459b42ef51ae3baaad4bde5/distrobox#L1). This makes every subcommand like `distrobox-create`, to which the main command `distrobox create` [delegates real work](https://github.com/89luca89/distrobox/blob/ecbf27e880fb60f61459b42ef51ae3baaad4bde5/distrobox#L67), erroneously assumes that it's called using its fully-resolved path (that is the /nix/store path). These nix store paths eventually get [substituted](https://github.com/89luca89/distrobox/blob/ecbf27e880fb60f61459b42ef51ae3baaad4bde5/distrobox-create#L715) in the distrobox generated cmdline above, since `distrobox-create` uses `$0` to [determine the host paths](https://github.com/89luca89/distrobox/blob/ecbf27e880fb60f61459b42ef51ae3baaad4bde5/distrobox-create#L91) to bind mount over.

I manage to fix this by removing the shebang line before building with
```
  postPatch = ''
    sed -i '1d' distrobox
  '';
```

or maybe we can ask `wrapProgram` to generate something like
```
exec bash -c '. "$@"' "$0" "/nix/store/5xmvdwa7cyaq2n5psqw98k8prv6hxdrr-distrobox-1.8.2.2/bin/.distrobox-wrapped"  "$@"
```
?

New to the Nix (and packaging in general) world, so have no idea any of these are correct and following the best practice. Please help me check, thank you!
