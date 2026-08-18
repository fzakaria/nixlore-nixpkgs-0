From: "prescientmoon" <prescientmoon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] (Draft) NixOS vars
Date: Tue, 18 Aug 2026 15:24:58 +0000
Message-ID: <547171.rc3805491251@nixpkgs.nixlore.dev>
In-Reply-To: <547171.rc3785289251@nixpkgs.nixlore.dev>
References: <547171@nixpkgs.nixlore.dev> <547171.rc3785289251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547171#discussion_r3805491251
X-GitHub-Login: prescientmoon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/vars.nix b/nixos/modules/security/vars.nix
> @@ -0,0 +1,342 @@
> [...]
> +
> +            This option is not currently used by the CLI.
> +          '';
> +          type = lib.types.bool;
> +          default = true;
> +        };
> +
> +        secret = lib.mkOption {

I ended up removing that flag. We discussed this a few meetups ago, but I forgot to actually make the change. Thanks for pointing it out!

The idea is that if generator `A` has a "public" file, the user can simply write a generator `B` that depends on `A`, with a script that simply copies said file over. The `B` generator can then use a plain-text backend, thus effectively making said file public.

This is a bit more tedious, although we decided to go with it for the sake of simplicity (doing otherwise would require threading the public/private flag to pretty much every backend script, etc).
