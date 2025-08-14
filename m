From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: remove nixfmt from update scripts' shebangs
Date: Thu, 14 Aug 2025 12:36:19 +0000
Message-ID: <433588.c3188302943@nixpkgs.nixlore.dev>
In-Reply-To: <433588@nixpkgs.nixlore.dev>
References: <433588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433588#issuecomment-3188302943
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> In fact, I would prefer if update.sh also used a pure shell. I just tested this, and it works:
> 
> ```
> +#!nix-shell --pure -I nixpkgs=./. -i bash -p curl jq nix gnused nixfmt cacert
> ```

This works by accident, because we don't use any configuration for `nixfmt`. Using `nixfmt` directly via `nix-shell`'s shebang is not going to work in general. Formatters are configured via treefmt-nix and any formatters you get directly via their package lose that configuration.

We should not think about `nixfmt` anymore, but about "how can we run `treefmt` in update scripts?". This makes this a bit clearer, I think.
