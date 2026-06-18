From: "benaryorg" <benaryorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/cgit: serve assets below `...nginx.location`
Date: Thu, 18 Jun 2026 02:30:18 +0000
Message-ID: <526873.rc3432619957@nixpkgs.nixlore.dev>
In-Reply-To: <526873.rc3338092483@nixpkgs.nixlore.dev>
References: <526873@nixpkgs.nixlore.dev> <526873.rc3338092483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526873#discussion_r3432619957
X-GitHub-Login: benaryorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/cgit.nix b/nixos/modules/services/networking/cgit.nix
> @@ -300,12 +309,27 @@ in
> [...]
> +              )
> +              (
> +                lib.filterAttrs (option: fileName: !cfg.settings ? ${option}) {
> +                  css = "cgit.css";
> +                  favicon = "favicon.ico";
> +                  js = "cgit.js";
> +                  logo = "cgit.png";
> +                }

The code in your pull request includes the following snippets:

https://github.com/schnusch/nixpkgs/blob/ba893d1e4381ae28cb8fab82b372c12c13d5f3f6/nixos/modules/services/networking/cgit.nix#L98-L104

https://github.com/schnusch/nixpkgs/blob/ba893d1e4381ae28cb8fab82b372c12c13d5f3f6/nixos/modules/services/networking/cgit.nix#L321-L326

Both of these include the attrset keys *css*, *favicon*, *js*, and *logo*.
If one of these snippets but not the other is changed during development of *nixpkgs* then this will likely lead to bugs.
Since of of these pieces of code need to refer to the same set of keys, those keys should be factored out into a *let* binding which can then be used in both places, without risk of those two definitions diverging.

If for instance the *cgit* logo were to change from a PNG to an SVG upstream, then the current code in your PR will require the nixpkgs maintainers to change the same string from `"cgit.png"` to `"cgit.svg"` in *two* places.
However the Nix code in question could be written in a way that only includes the string once via a binding which is then reused, avoiding any inconsistencies within the Nix code.
