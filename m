From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] draupnir: remove usage of mkYarnPackage, modernize
Date: Fri, 21 Nov 2025 22:45:52 +0000
Message-ID: <463630.rc2551152374@nixpkgs.nixlore.dev>
In-Reply-To: <463630.rc2549370153@nixpkgs.nixlore.dev>
References: <463630@nixpkgs.nixlore.dev> <463630.rc2549370153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463630#discussion_r2551152374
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

I don't think compression should impact either one's size very much, nor does it matter(imo) considering that the wrapper contributes so little to the actual size of the package on disk even after decompression. Also, I've never had the need to `cat` binaries or wrappers and even if I did, it's a niche usecase and I(at least personally) would understand it more by just reading the nix code.

Edit 1: The wrapper binary is only 250 bytes, and files on unix systems are at least one block, which on my disk seems to be 4kb, so compression or space concerns aren't really an issue here.
