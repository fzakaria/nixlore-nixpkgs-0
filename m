From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/opengist: init; opengist: add git to path
Date: Tue, 01 Sep 2026 16:12:45 +0000
Message-ID: <555141.rc3906055834@nixpkgs.nixlore.dev>
In-Reply-To: <555141.rc3897307065@nixpkgs.nixlore.dev>
References: <555141@nixpkgs.nixlore.dev> <555141.rc3897307065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555141#discussion_r3906055834
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/opengist.nix b/nixos/modules/services/web-apps/opengist.nix
> @@ -0,0 +1,400 @@
> [...]
> +    oneOf
> +    path
> +    str
> +    submodule
> +    ;
> +in
> +{
> +  options.services.opengist = {

While introducing a normal nixos module first and changing it to a modular service later is possible without breaking changes. https://github.com/NixOS/nixpkgs/pull/475372

But so far we haven't merged such a change in the repo. So I think it is best to decide whether to go with a modular service from the very beginning.

If you're willing to experiment with them and try to use them in your nixos config and are happy with how it works, I suggest to convert the nixos module into it in this pr itself.

For the documentation, https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/development/modular-services.md

Also other modular services are neatly listed here, https://github.com/NixOS/nixpkgs/blob/f1ad833a32a7d50dc66d18fb3ab55588914b7c59/nixos/modules/misc/documentation/modular-services.nix#L22
 
You can look at how they are implemented in nixpkgs as reference.
