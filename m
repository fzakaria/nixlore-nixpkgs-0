From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib/modules: expanded error message when no options defined
Date: Sat, 25 Apr 2026 21:29:01 +0000
Message-ID: <512256.rc3142605069@nixpkgs.nixlore.dev>
In-Reply-To: <512256.rc3131000779@nixpkgs.nixlore.dev>
References: <512256@nixpkgs.nixlore.dev> <512256.rc3131000779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512256#discussion_r3142605069
X-GitHub-Login: hsjobeki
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

first "defined" vs "declared" is a loaded distinction in NixOS. declaring an option (in options) and defining a value (in config) are different things. Mixing them in error messages is misleading.

second it vague, it doesn't tell the user what to do. A typo is a very - probably one of the most - common mistakes, asking the user to checking for it seems right to me
