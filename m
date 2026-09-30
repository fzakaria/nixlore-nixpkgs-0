From: "jackrosenberg" <jackrosenberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pangolin-cli: 0.16.0 -> 0.18.0
Date: Wed, 30 Sep 2026 12:09:43 +0000
Message-ID: <568512.rc4144402016@nixpkgs.nixlore.dev>
In-Reply-To: <568512.rc4143969930@nixpkgs.nixlore.dev>
References: <568512@nixpkgs.nixlore.dev> <568512.rc4143969930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568512#discussion_r4144402016
X-GitHub-Login: jackrosenberg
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

yea, that's the tricky part - and why i want to know how/why they use newt in the cli. We can't guarantee how users have newt installed (or even if they have newt installed) in most cases this will be correct. But not all :( I think this will be fine to merge for now, if something breaks we can fix it then.
