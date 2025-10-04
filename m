From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prl-tools: 26.0.1-57243 -> 26.1.1-57288
Date: Sat, 04 Oct 2025 09:19:25 +0000
Message-ID: <448165.rc2403871574@nixpkgs.nixlore.dev>
In-Reply-To: <448165.patch.cf2677a91807@nixpkgs.nixlore.dev>
References: <448165@nixpkgs.nixlore.dev> <448165.patch.cf2677a91807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448165#discussion_r2403871574
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/prl-tools/package.nix b/pkgs/by-name/pr/prl-tools/package.nix
> @@ -139,6 +112,10 @@ stdenv.mkDerivation (finalAttrs: {
>        rm -f bin/prltoolsd
>        mv bin/prltoolsd.tmp bin/prltoolsd
>  
> +      # replace hardcoded /usr/bin/prl_fsd
> +      substituteInPlace ../mount.fuse.prl_fsd \
> +        --replace "/usr/bin/prl_fsd" "$out/bin/prl_fsd"

```suggestion
        --replace-fail "/usr/bin/prl_fsd" "$out/bin/prl_fsd"
```
