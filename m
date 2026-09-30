From: "ToBinio" <ToBinio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pangolin-cli: 0.16.0 -> 0.18.0
Date: Wed, 30 Sep 2026 11:27:40 +0000
Message-ID: <568512.rc4144047196@nixpkgs.nixlore.dev>
In-Reply-To: <568512.rc4143969930@nixpkgs.nixlore.dev>
References: <568512@nixpkgs.nixlore.dev> <568512.rc4143969930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568512#discussion_r4144047196
X-GitHub-Login: ToBinio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/pangolin-cli/package.nix b/pkgs/by-name/pa/pangolin-cli/package.nix
> @@ -10,20 +10,30 @@
> [...]
> +      exit 1
> +    fi
> +    ldflags+=" -X github.com/fosrl/cli/internal/version.NewtVersionOverride=$NEWT_VERSION"
> +  '';
> +
>    ldflags = [
>      "-X github.com/fosrl/cli/internal/version.Version=${finalAttrs.version}"
> +    "-X github.com/fosrl/cli/internal/config.ManagedBy=nix"

can we just do that?
Because, with my understanding, the versions might not be correct.

like currently fosrl-newt on nixpkgs is 0.17.0 while the [go.mod](https://github.com/fosrl/cli/blob/main/go.mod) already has 0.18.0
