From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/crowdsec: init module
Date: Wed, 27 Aug 2025 15:11:12 +0000
Message-ID: <437310.rc2304284676@nixpkgs.nixlore.dev>
In-Reply-To: <437310.patch.a2c6b5e6af20@nixpkgs.nixlore.dev>
References: <437310@nixpkgs.nixlore.dev> <437310.patch.a2c6b5e6af20@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437310#discussion_r2304284676
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/crowdsec.nix b/nixos/modules/services/security/crowdsec.nix
> @@ -0,0 +1,959 @@
> [...]
> +            type = lib.types.submodule {
> +              options = {
> +                s00Raw = lib.mkOption {
> +                  type = lib.types.listOf format.type;
> +                  default = [ ];
> +                  description = ''
> +                    A list of stage s00-raw specifications. Most of the time, those are already included in the hub, but are presented here anyway.
> +                    See <https://docs.crowdsec.net/docs/parsers/intro> for details.

Q: is it intended that these "See xyz for details" notes are on the same line or a separate line to the rest of the description?

Having a line break here is great for reading the code, regardless of how you want the docs to render, and complies with the [one-sentence-per-line](https://github.com/NixOS/nixpkgs/blob/master/doc/README.md#one-sentence-per-line) guidance. However if you want to _render_ a line break or new paragraph then it's not enough:

- If you want to render a plain line break, you must end the prior line with a `\` character.
- If you want to render a paragraph break, you must separate the paragraphs with a blank line.
