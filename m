From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] various: remove by-name overrides
Date: Sun, 25 Jan 2026 21:48:37 +0000
Message-ID: <474456.rc2725951369@nixpkgs.nixlore.dev>
In-Reply-To: <474456.patch.1d96fe4f4108@nixpkgs.nixlore.dev>
References: <474456@nixpkgs.nixlore.dev> <474456.patch.1d96fe4f4108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474456#discussion_r2725951369
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fr/freedv/package.nix b/pkgs/by-name/fr/freedv/package.nix
> @@ -27,6 +27,7 @@
>  }:
>  
>  let
> +  codec2' = codec2.override { freedvSupport = true; };

If we want to keep the overriding interface, we could pass these as an argument at the top "imports".
So instead of putting it in a let block, we could do:
```nix
{
  codec2,
  codec2' ? codec2.override { freedvSupport = true; },
  # other dependencies
}:
```

This solves the problem which the previous PR was blocked for (and partially why this PR was stalled for), as it makes it possible to use a custom `codec2` as before, except the user has to use `freedv.override { codec2' = someCustomCodec2; }` instead of `freedv.override { codec2 = someCustomCodec2; }`.

Best would be to split these kinds of changes to it's own PR and hopefully get some feedback from other people if we should even keep the possibility of overriding dependencies as they were in `all-packages.nix` in the cost of introducing this pattern treewide. We already introduced it for some packages.
