From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/tor: replace `ints.between 0 65535` with `lib.types.ints.u16`
Date: Tue, 28 Oct 2025 02:30:02 +0000
Message-ID: <456334.rc2467687522@nixpkgs.nixlore.dev>
In-Reply-To: <456334.patch.ed404818611e@nixpkgs.nixlore.dev>
References: <456334@nixpkgs.nixlore.dev> <456334.patch.ed404818611e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456334#discussion_r2467687522
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/tor.nix b/nixos/modules/services/security/tor.nix
> @@ -795,7 +795,7 @@ in
>                      };
>                      options.HiddenServiceMaxStreams = lib.mkOption {
>                        description = (descriptionGeneric "HiddenServiceMaxStreams");
> -                      type = with lib.types; nullOr (ints.between 0 65535);
> +                      type = with lib.types; nullOr port;

This looks a bit weird. Even if the the upper limit is imposed by the amount of ports, I'd still consider this option's type to be a quantity rather than one specific port.

Would it be better to use `nullOr ints.u16`?
