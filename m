From: "Notarin" <Notarin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib/modules: expanded error message when no options defined
Date: Sat, 25 Apr 2026 14:12:13 +0000
Message-ID: <512256.rc3142051973@nixpkgs.nixlore.dev>
In-Reply-To: <512256.rc3131000779@nixpkgs.nixlore.dev>
References: <512256@nixpkgs.nixlore.dev> <512256.rc3131000779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512256#discussion_r3142051973
X-GitHub-Login: Notarin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/modules.nix b/lib/modules.nix
> @@ -361,6 +361,12 @@ let
> [...]
>  
>                  It seems as if you're trying to declare an option by placing it into `config' rather than `options'!
> +                This can also occur when a `config` value is defined without a corresponding option declaration.
> +
> +                To resolve this, verify that:
> +                - The option is declared in `options', not `config'.
> +                - All modules that declare the option are included in `imports'.
> +                - You have defined the necessary option.

I'm not sure about this. I feel that mentioning "hey you forgot to actually make the option" is more helpful than "you have a typo here".
