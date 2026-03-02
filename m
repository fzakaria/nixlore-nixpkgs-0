From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] sing-box: support naive outbound
Date: Mon, 02 Mar 2026 01:52:58 +0000
Message-ID: <495515.rc2870177927@nixpkgs.nixlore.dev>
In-Reply-To: <495515.patch.e99be1b21f7e@nixpkgs.nixlore.dev>
References: <495515@nixpkgs.nixlore.dev> <495515.patch.e99be1b21f7e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495515#discussion_r2870177927
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/si/sing-box/package.nix b/pkgs/by-name/si/sing-box/package.nix
> @@ -30,20 +37,45 @@ buildGoModule (finalAttrs: {
> [...]
> +    chmod -R u+w .
> +    cp -r ${cronet-go}/ .
> +    ${lib.optionalString (!withStaticCronet) ''
> +      patch -p1 < ${./cronet-go.patch}
> +      substituteInPlace internal/cronet/loader_unix.go \
> +        --subst-var out
> +    ''}
> +    cd ../../../..

```suggestion
    pushd vendor/github.com/sagernet/cronet-go
    chmod -R u+w .
    cp -r ${cronet-go}/ .
    ${lib.optionalString (!withStaticCronet) ''
      patch -p1 < ${./cronet-go.patch}
      substituteInPlace internal/cronet/loader_unix.go \
        --subst-var out
    ''}
    popd
```
