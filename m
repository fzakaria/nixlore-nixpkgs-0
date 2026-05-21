From: "Adda0" <Adda0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] anytype: 0.54.11 -> 0.55.5
Date: Thu, 21 May 2026 14:35:29 +0000
Message-ID: <520906.rc3281986543@nixpkgs.nixlore.dev>
In-Reply-To: <520906.patch.2684678b1ebb@nixpkgs.nixlore.dev>
References: <520906@nixpkgs.nixlore.dev> <520906.patch.2684678b1ebb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520906#discussion_r3281986543
X-GitHub-Login: Adda0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/anytype/package.nix b/pkgs/by-name/an/anytype/package.nix
> @@ -60,26 +119,53 @@ buildNpmPackage (finalAttrs: {
> [...]
>        cp "$lang" "dist/lib/json/lang/$(basename $lang)"
>      done
>  
> -    npm run build
> -    npm run build:nmh
> +    # $HOME/.cache/go-build.
> +    export GOCACHE=$(mktemp -d)
> +    # go build -o dist/nativeMessagingHost ./go/nativeMessagingHost.go

nit: This is only a comment describing what the bun run will do, right? I suggest clarifying the comment so we do not later think it is a former command executed manually and just commented out.
