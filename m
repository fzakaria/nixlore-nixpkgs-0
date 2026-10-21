From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cdxgen: Prune deps before installation
Date: Wed, 21 Oct 2026 06:57:49 +0000
Message-ID: <576671.rc4333898834@nixpkgs.nixlore.dev>
In-Reply-To: <576671.patch.140af6d7eef9@nixpkgs.nixlore.dev>
References: <576671@nixpkgs.nixlore.dev> <576671.patch.140af6d7eef9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576671#discussion_r4333898834
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cd/cdxgen/package.nix b/pkgs/by-name/cd/cdxgen/package.nix
> @@ -42,6 +42,7 @@ stdenv.mkDerivation (finalAttrs: {
>    installPhase = ''
>      runHook preInstall
>  
> +    CI=true pnpm prune --prod --ignore-scripts
>      mkdir -p $out/bin $out/lib
>      cp -r * $out/lib

IMO we should explain a bit why we're doing this:

```suggestion
    # Removes extraneous packages for a smaller closure
    CI=true pnpm prune --prod --ignore-scripts

    mkdir -p $out/bin $out/lib
    cp -r * $out/lib
```
