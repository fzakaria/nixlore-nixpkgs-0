From: "benaryorg" <benaryorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/cgit: serve assets below `...nginx.location`
Date: Tue, 02 Jun 2026 01:34:24 +0000
Message-ID: <526873.rc3338092483@nixpkgs.nixlore.dev>
In-Reply-To: <526873.patch.ba893d1e4381@nixpkgs.nixlore.dev>
References: <526873@nixpkgs.nixlore.dev> <526873.patch.ba893d1e4381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526873#discussion_r3338092483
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

This could be rewritten as *builtins.elem* in a much more condensed and readable version.
However I can see that the intention was that this attrset be equal with the one declared earlier in the file.
This will only reliably prevent the two pieces of code from diverging by actually using the same attrset via a binding, otherwise they are bound to eventually be out of sync.
