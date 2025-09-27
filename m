From: "elde-n" <elde-n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sway: unnecessary dependency on swaybg
Date: Sat, 27 Sep 2025 11:14:06 +0000
Message-ID: <446378.c3341536139@nixpkgs.nixlore.dev>
In-Reply-To: <446378@nixpkgs.nixlore.dev>
References: <446378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/446378#issuecomment-3341536139
X-GitHub-Login: elde-n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Even if something is a dependency by default, you can always just make it not-so.
> 
> Here, you could make an overlay to nullify `swaybg`, this will affect all uses of `pkgs.swaybg`:
> 
> {
>   nixpkgs.overlays = [ (f: _: { swaybg = f.emptyDirectory; }) ];
> }
> 
> (I assume `pkgs.emptyDirectory` is safer than `null`...)
> 
> Or override it just for `sway` as used in the module:
> 
> { pkgs, ... }:
> {
>   programs.sway.package = pkgs.sway.override {
>     sway-unwrapped = pkgs.sway-unwrapped.override { swaybg = pkgs.emptyDirectory; };
>   };
> }
> 
> Regardless, the default package must be sane and include `swaybg` by default.

Thanks the overlay solution worked.
However I still think there should be an option to disable it with a flag, since many other binary package based distributions have it as optional.

But I'm closing this issue since I don't think this is going to get solved.
