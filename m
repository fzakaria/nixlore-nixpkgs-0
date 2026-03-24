From: "TornaxO7" <TornaxO7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/crowdsec: refactor architecture
Date: Tue, 24 Mar 2026 19:26:31 +0000
Message-ID: <446307.c4120818963@nixpkgs.nixlore.dev>
In-Reply-To: <446307@nixpkgs.nixlore.dev>
References: <446307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446307#issuecomment-4120818963
X-GitHub-Login: TornaxO7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > If I'm not mistaken: No they are usual files but I can test that later.
> 
> Just by looking at the[ module option](https://search.nixos.org/options?channel=25.11&show=environment.etc&query=environment.etc) it seems they are symlinks. And, I may have misunderstood the [module itself](https://github.com/NixOS/nixpkgs/blob/nixos-unstable/nixos/modules/system/etc/etc.nix), but it looks like it creates the files in the `/nix/store` and then links them to the desired path in `/etc`, hence the read-only property.

That's weird.
I added the following to my system config:
```nix
      etc."test/file.txt" = {
        user = "tornax";
        group = "tornax";
        mode = "0750";
        text = "hello there";
      };
```
and after a `sudo nixos-rebuild test --flake .` I'm getting
```
> file /etc/test/file.txt
/etc/test/file.txt: ASCII text, with no line terminators
```
and I can open up my editor, change it and write it.
