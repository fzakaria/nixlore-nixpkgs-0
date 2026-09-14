From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] nixos/tests: implement X11 for nspawn; nixos/tests/firefox*: migrate to nspawn
Date: Mon, 14 Sep 2026 21:25:15 +0000
Message-ID: <543078.rc4009742674@nixpkgs.nixlore.dev>
In-Reply-To: <543078.patch.da5f434bcccf@nixpkgs.nixlore.dev>
References: <543078@nixpkgs.nixlore.dev> <543078.patch.da5f434bcccf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543078#discussion_r4009742674
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/testing/test-instrumentation.nix b/nixos/modules/testing/test-instrumentation.nix
> @@ -92,6 +92,29 @@ in
> [...]
> +            backend = lib.mkOption {
> +              type = lib.types.enum [ "x11" ];
> +            };
> +            display = lib.mkOption {
> +              type = lib.types.str;
> +              default = ":0";
> +            };
> +            xauthority = lib.mkOption {

Is this a layering violation? How does this option make sense to have if we hope to support wayland someday? Is the idea that it would become a nullable option that's set if and only if `backend == "x11"`?

Am I correctly guessing that we're implementing a sum type? Would [`types.attrTag`](https://nixos.org/manual/nixos/stable/#sec-option-types-sums) be a better way to represent this?
