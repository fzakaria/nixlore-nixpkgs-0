From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gh-actions-lock: init at 0.2.0
Date: Tue, 13 Oct 2026 04:43:07 +0000
Message-ID: <568617.rc4254806930@nixpkgs.nixlore.dev>
In-Reply-To: <568617.rc4254762629@nixpkgs.nixlore.dev>
References: <568617@nixpkgs.nixlore.dev> <568617.rc4254762629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568617#discussion_r4254806930
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gh/gh-actions-lock/package.nix b/pkgs/by-name/gh/gh-actions-lock/package.nix
> @@ -0,0 +1,66 @@
> [...]
> +    hash = "sha256-EzS0oBdWpmyOI5EEaSVSwwT2FPX3vDz+njZVjx2AtyY=";
> +  };
> +
> +  # debug.ReadBuildInfo does not provide version information in buildGoModule.
> +  # Keep the upstream "v" prefix format because the "--json" includes it.
> +  postPatch = ''
> +    substituteInPlace cmd/gh-actions-lock/run.go \
> +      --replace-fail 'return info.Main.Version' 'return "v${finalAttrs.version}"'

I know many other packages (including other `gh-*` extensions) support that, but as far as I understand, this repository only works with `debug.ReadBuildInfo()`.
