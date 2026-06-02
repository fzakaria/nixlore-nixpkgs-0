From: "benaryorg" <benaryorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/cgit: serve assets below `...nginx.location`
Date: Tue, 02 Jun 2026 01:20:18 +0000
Message-ID: <526873.rc3338045921@nixpkgs.nixlore.dev>
In-Reply-To: <526873.patch.ba893d1e4381@nixpkgs.nixlore.dev>
References: <526873@nixpkgs.nixlore.dev> <526873.patch.ba893d1e4381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526873#discussion_r3338045921
X-GitHub-Login: benaryorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/cgit.nix b/nixos/modules/services/networking/cgit.nix
> @@ -94,7 +94,16 @@ let
> [...]
> +            {
> +              virtual-root = cfg.nginx.location;
> +              css = "${stripLocation cfg}/cgit.css";
> +              favicon = "${stripLocation cfg}/favicon.ico";
> +              js = "${stripLocation cfg}/cgit.js";
> +              logo = "${stripLocation cfg}/cgit.png";
> +            }
> +            // cfg.settings

As far as I can tell the defaults are already a freeform settings field, so why not use their respective *default* flag or *lib.mkDefault* to set their configuration values in the settings system?
That would make it more visible to a user wanting to override these.
[Overriding the *css* setting in *cgit* will make the code-path diverge from the default](https://git.zx2c4.com/cgit/tree/ui-shared.c?id=044821677c774cd24f25f1818ea51d09cc64b006#n825), which is fine by itself, however if a user wanted to *add* additional entries then they would have to add `"/cgit.css"` to their own list, without having any point of reference for that requirement on the NixOS module level.
Adding these settings to the defaults allows to document their use by the module, as well as serve as both an example and direct entrypoint for modification by users.
