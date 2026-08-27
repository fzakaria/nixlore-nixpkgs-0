From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.mutesync: migrate to pyproject, enable __structuredAttrs, use finalAttrs
Date: Thu, 27 Aug 2026 15:44:31 +0000
Message-ID: <557074.rc3873354451@nixpkgs.nixlore.dev>
In-Reply-To: <557074.rc3873185950@nixpkgs.nixlore.dev>
References: <557074@nixpkgs.nixlore.dev> <557074.rc3873185950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557074#discussion_r3873354451
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mutesync/default.nix b/pkgs/development/python-modules/mutesync/default.nix
> @@ -4,19 +4,27 @@
> [...]
> +
> +  __structuredAttrs = true;
>  
>    src = fetchPypi {
> -    inherit pname version;
> +    pname = "mutesync";
> +    inherit (finalAtrrs) version;
>      sha256 = "1lz3q3q9lw8qxxb8jyrak77v6hkxwi39akyx96j8hd5jjaq2k5qc";

Will that cause rebuilds? If it does, it's unlikely that someone will want to merge a large tree wide like that.
