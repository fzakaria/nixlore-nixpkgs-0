From: "ToasterUwU" <ToasterUwU@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] assetripper: 1.3.10 -> 1.3.12
Date: Sun, 15 Mar 2026 19:26:59 +0000
Message-ID: <500114.rc2937232885@nixpkgs.nixlore.dev>
In-Reply-To: <500114.rc2937223224@nixpkgs.nixlore.dev>
References: <500114@nixpkgs.nixlore.dev> <500114.rc2937223224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500114#discussion_r2937232885
X-GitHub-Login: ToasterUwU
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/as/assetripper/package.nix b/pkgs/by-name/as/assetripper/package.nix
> @@ -4,21 +4,32 @@
> [...]
> -    hash = "sha256-sqlZsUTeLyHHESNtC07F2FjgLXnuqgoPYRcgE57sq5k=";
> +    hash = "sha256-Y896m3KFmcv2kU6LkzrZuSAMLugSgmMXP0LINwgeKCQ=";
>    };
>  
> +  patches = [
> +    # https://github.com/AssetRipper/AssetRipper/pull/2153
> +    # Create temp path in the system temp directory instead of the unwritable installation directory
> +    (fetchpatch {

Looks like it, in the linked PR the maintainer talks about how it used to work like this and that the windows users didnt like the sideeffects and therefor it was removed.
