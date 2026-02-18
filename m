From: "iamanaws" <iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] signal-desktop: fix darwin build
Date: Wed, 18 Feb 2026 03:17:58 +0000
Message-ID: <438033.rc2820140108@nixpkgs.nixlore.dev>
In-Reply-To: <438033.rc2818771551@nixpkgs.nixlore.dev>
References: <438033@nixpkgs.nixlore.dev> <438033.rc2818771551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438033#discussion_r2820140108
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/si/signal-desktop/package.nix b/pkgs/by-name/si/signal-desktop/package.nix
> @@ -200,6 +217,30 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +      |= del(
> +        .artifactBuildCompleted,
> +        .afterSign,
> +        .afterPack,
> +        .afterAllArtifactBuild
> +      ) |
> +      .build.mac |= del(.sign)
> +    ' package.json > package.json.tmp

Yes, I made that change before and forgot it there.

it's removed now
