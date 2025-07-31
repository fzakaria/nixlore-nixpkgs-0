From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zoom-us: silently fails to launch, possibly related to audio/pipewire
Date: Thu, 31 Jul 2025 03:24:11 +0000
Message-ID: <428434.c3138434374@nixpkgs.nixlore.dev>
In-Reply-To: <428434@nixpkgs.nixlore.dev>
References: <428434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/428434#issuecomment-3138434374
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@witchof0x20 wrote:
> Ran through the commits and `rm -r ~/.zoom; NIXPKGS_ALLOW_UNFREE=1 nix run --impure github:nixos/nixpkgs/5fbda4f2fc2e23b3d65d569f0499b1fb437dac47#zoom-us#zoom-us` is the first to fail to start for me
> 
> [5fbda4f](https://github.com/NixOS/nixpkgs/commit/5fbda4f2fc2e23b3d65d569f0499b1fb437dac47)

Thanks for investigating.  I haven't realized until now that this is my commit you identified as the culprit.  Sorry for breaking zoom with this.  Since the original reason for unsetting `QT_PLUGIN_PATH` was gone (for me), I assumed we no longer need it.

@philiptaron wrote:
> [@Yarny0](https://github.com/Yarny0), should we revert [5fbda4f](https://github.com/NixOS/nixpkgs/commit/5fbda4f2fc2e23b3d65d569f0499b1fb437dac47)? It appears that `QT_PLUGIN_PATH` was load bearing for non-NixOS users.

Yes .. and no: we should only revert the `QT_PLUGIN_PATH`.  In other words, we should reinclude a line like this:

```nix
extraPreBwrapCmds = "unset QT_PLUGIN_PATH";
```

I'm busy for the next 12h, then I can prepare a pull request ... unless someone else is quicker :-)
