From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] python3Packages.jax: 0.9.2 -> 0.10.0
Date: Thu, 23 Apr 2026 22:44:50 +0000
Message-ID: <511567.rc3134346073@nixpkgs.nixlore.dev>
In-Reply-To: <511567.patch.25f652d97518@nixpkgs.nixlore.dev>
References: <511567@nixpkgs.nixlore.dev> <511567.patch.25f652d97518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511567#discussion_r3134346073
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/chex/default.nix b/pkgs/development/python-modules/chex/default.nix
> @@ -33,6 +34,18 @@ buildPythonPackage (finalAttrs: {
>      hash = "sha256-lJ9+kvG7dRtfDVgvkcJ9/jtnX0lMfxY4mmZ290y/74U=";
>    };
>  
> +  patches = [
> +    # jax.device_put_replicated is removed in jax 0.10.0
> +    # This fix was merged upstream -> remove when updating to the next release
> +    (fetchpatch2 {
> +      url = "https://github.com/google-deepmind/chex/commit/5fbd2c9a9936799daf92354e0307b9e88b9cc163.patch";

`?full_index=1` required for fetchpatch2?
