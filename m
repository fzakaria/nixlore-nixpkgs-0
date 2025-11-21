From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] draupnir: remove usage of mkYarnPackage, modernize
Date: Fri, 21 Nov 2025 16:10:02 +0000
Message-ID: <463630.rc2550268055@nixpkgs.nixlore.dev>
In-Reply-To: <463630.rc2549370153@nixpkgs.nixlore.dev>
References: <463630@nixpkgs.nixlore.dev> <463630.rc2549370153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463630#discussion_r2550268055
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dr/draupnir/package.nix b/pkgs/by-name/dr/draupnir/package.nix
> @@ -1,107 +1,111 @@
> [...]
> -    tag = "v${version}";
> +    tag = "v${finalAttrs.version}";
>      hash = "sha256-PJg+ybWe7mtLgqrBZP0xKeKWc2FPv7koyjsHyK5uRKs=";
>    };
>  
>    nativeBuildInputs = [
> -    makeWrapper
> +    makeBinaryWrapper

Binary wrappers are faster than the normal shell-based wrappers(its not really noticable but its a free performance benefit so 🤷 )
