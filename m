From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] volatility3: use license from `lib.licenses`
Date: Fri, 21 Aug 2026 05:59:10 +0000
Message-ID: <554235.rc3827635743@nixpkgs.nixlore.dev>
In-Reply-To: <554235.rc3816905170@nixpkgs.nixlore.dev>
References: <554235@nixpkgs.nixlore.dev> <554235.rc3816905170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554235#discussion_r3827635743
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vo/volatility3/package.nix b/pkgs/by-name/vo/volatility3/package.nix
> @@ -54,11 +54,7 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
> [...]
>      homepage = "https://www.volatilityfoundation.org/";
>      changelog = "https://github.com/volatilityfoundation/volatility3/releases/tag/${finalAttrs.src.tag}";
> -    license = {
> -      # Volatility Software License 1.0
> -      free = false;
> -      url = "https://www.volatilityfoundation.org/license/vsl-v1.0";
> -    };
> +    license = lib.licenses.vol-sl;

This should be marked as unfree as it does not seem to pass Debian's `The Desert Island test` and `The Dissident test` according to https://github.com/volatilityfoundation/volatility3/issues/208#issuecomment-804284755 and also a self check.
