From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] nixos/tests: implement X11 for nspawn; nixos/tests/firefox*: migrate to nspawn
Date: Mon, 14 Sep 2026 21:08:17 +0000
Message-ID: <543078.rc4009608620@nixpkgs.nixlore.dev>
In-Reply-To: <543078.patch.da5f434bcccf@nixpkgs.nixlore.dev>
References: <543078@nixpkgs.nixlore.dev> <543078.patch.da5f434bcccf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543078#discussion_r4009608620
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/testing/test-instrumentation.nix b/nixos/modules/testing/test-instrumentation.nix
> @@ -92,6 +92,29 @@ in
> [...]
> +            };
> +            display = lib.mkOption {
> +              type = lib.types.str;
> +              default = ":0";
> +            };
> +            xauthority = lib.mkOption {
> +              type = lib.types.str;
> +              default = "/root/.Xauthority";

Harping on defaults again: do these really make sense here? If someone were to add a second "display target", wouldn't they *have* to specify `display` at least? They feel more like example values to me.
