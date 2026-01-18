From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] patch-shebangs: always --update --host shebangs
Date: Sun, 18 Jan 2026 13:50:17 +0000
Message-ID: <481311.rc2702428870@nixpkgs.nixlore.dev>
In-Reply-To: <481311.rc2702425057@nixpkgs.nixlore.dev>
References: <481311@nixpkgs.nixlore.dev> <481311.rc2702425057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481311#discussion_r2702428870
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cu/curlMinimal/package.nix b/pkgs/by-name/cu/curlMinimal/package.nix
> @@ -101,8 +102,13 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>    # necessary for FreeBSD code path in configure
> +  #
> +  # Specifically, `wcurl` is distributed to $bin, so should be patched with
> +  # host's runtimeShell. This is done before patching the rest of the scripts
> +  # because patchShebangs doesn't patch already patched scripts.
>    postPatch = ''
>      substituteInPlace ./config.guess --replace-fail /usr/bin/uname uname
> +    patchShebangs --host scripts/wcurl

I also just found out about `--update` https://github.com/NixOS/nixpkgs/blob/4dc836c9eca733803434d7b2b89a96deb50c4b9e/pkgs/build-support/setup-hooks/patch-shebangs.sh#L19 which will update shebangs even if they already point to the store
