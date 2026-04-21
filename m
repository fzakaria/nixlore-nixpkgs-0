From: "Infinidoge" <Infinidoge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] discord: fetch distros at build time
Date: Tue, 21 Apr 2026 14:49:07 +0000
Message-ID: <507728.rc3118297298@nixpkgs.nixlore.dev>
In-Reply-To: <507728.patch.c153f6b738fe@nixpkgs.nixlore.dev>
References: <507728@nixpkgs.nixlore.dev> <507728.patch.c153f6b738fe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507728#discussion_r3118297298
X-GitHub-Login: Infinidoge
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

NIT: Since Canary has switched, should update the comment
