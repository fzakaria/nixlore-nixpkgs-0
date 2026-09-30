From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/music-assistant: document how to provide service credentials
Date: Wed, 30 Sep 2026 11:30:33 +0000
Message-ID: <564869.rc4144070280@nixpkgs.nixlore.dev>
In-Reply-To: <564869@nixpkgs.nixlore.dev>
References: <564869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564869#discussion_r4144070280
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mu/music-assistant/package.nix b/pkgs/by-name/mu/music-assistant/package.nix
> @@ -4,11 +4,14 @@
> [...]
> +  fetchurl,
>    ffmpeg_7-headless,
>    nixosTests,
>    openssl,
>    replaceVars,
> +  unzip,
>    writableTmpDirAsHomeHook,
> +  includeAppSecrets ? true,

If upstream has questionable licensing with this, we gate it behind config.allowUnfree and document in the package option, that you need to explicitly opt into this.

Also then we set meta.licenses to lib.licenses.unfree.
