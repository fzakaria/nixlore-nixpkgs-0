From: "4evy" <4evy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] discord: fetch distros at build time
Date: Thu, 23 Apr 2026 19:20:06 +0000
Message-ID: <507728.rc3133231653@nixpkgs.nixlore.dev>
In-Reply-To: <507728.rc3118297298@nixpkgs.nixlore.dev>
References: <507728@nixpkgs.nixlore.dev> <507728.rc3118297298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507728#discussion_r3133231653
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/discord/linux.nix b/pkgs/applications/networking/instant-messengers/discord/linux.nix
> @@ -184,15 +164,122 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> 
> -    chmod +x $out/opt/${binaryName}/${binaryName}
> -    patchelf --set-interpreter ${stdenv.cc.bintools.dynamicLinker} \
> -        $out/opt/${binaryName}/${binaryName}
> +      ''
> +    else
> +      ''
> +        # Tarball layout (stable, ptb, canary): the tarball unpacks into a

Fixed: https://github.com/NixOS/nixpkgs/compare/3eea818696141251e12f4f5f257c5081b19ca99c..2ce831fbb029d3da6de33797a8f81e4730b595a3
