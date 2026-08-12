From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openttd: support darwin
Date: Wed, 12 Aug 2026 18:05:57 +0000
Message-ID: <551013.rc3769058776@nixpkgs.nixlore.dev>
In-Reply-To: <551013.patch.55db1790c98b@nixpkgs.nixlore.dev>
References: <551013@nixpkgs.nixlore.dev> <551013.patch.55db1790c98b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551013#discussion_r3769058776
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openttd/package.nix b/pkgs/by-name/op/openttd/package.nix
> @@ -121,17 +136,33 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +      --replace-fail 'fixup_bundle(\"\''${CMAKE_INSTALL_PREFIX}/../MacOS/openttd\"  \"\" \"\")' \
> +                     '# fixup_bundle disabled for Nix builds'
>    '';
>  
>    postInstall =
> +    let
> +      basesetDirectory =
> +        if stdenv.isDarwin then

```suggestion
        if stdenv.hostPlatform.isDarwin then
```
