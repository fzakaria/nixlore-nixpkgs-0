From: "rhendric" <rhendric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.options: add `mkEnabledOption`
Date: Mon, 17 Aug 2026 22:39:10 +0000
Message-ID: <553735.rc3799313211@nixpkgs.nixlore.dev>
In-Reply-To: <553735.patch.aa7ecfa52eaf@nixpkgs.nixlore.dev>
References: <553735@nixpkgs.nixlore.dev> <553735.patch.aa7ecfa52eaf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553735#discussion_r3799313211
X-GitHub-Login: rhendric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/options.nix b/lib/options.nix
> @@ -47,6 +47,46 @@ let
> [...]
> +    {
> +      default ? false,
> +      name,
> +    }:
> +    lib.mkOption {
> +      inherit default;
> +      example = !default;
> +      description = "Whether to ${if default then "disable" else "enable"} ${name}.";

HUGE 👎 on having an option's documentation read ‘whether to disable’ something, when a value of `true` means that it is enabled.
