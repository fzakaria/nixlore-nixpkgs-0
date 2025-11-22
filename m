From: "TheArcaneBrony" <TheArcaneBrony@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] draupnir: remove usage of mkYarnPackage, modernize
Date: Sat, 22 Nov 2025 11:43:29 +0000
Message-ID: <463630.rc2553094298@nixpkgs.nixlore.dev>
In-Reply-To: <463630.rc2549370153@nixpkgs.nixlore.dev>
References: <463630@nixpkgs.nixlore.dev> <463630.rc2549370153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463630#discussion_r2553094298
X-GitHub-Login: TheArcaneBrony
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

Yeah, I suppose it's fair to call out the size that it doesn't really matter due to being smaller than the block size on most systems.
I tend to use `cat` on the wrapper scripts mainly to either figure out what they point to on the fly, or to see as reference to how they relate to my `makeWrapper` arguments, but I suppose that's kind of a weak point.
