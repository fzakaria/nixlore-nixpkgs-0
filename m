From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ory-talos: init at 26.2.0
Date: Wed, 24 Jun 2026 06:07:00 +0000
Message-ID: <534800.rc3464900035@nixpkgs.nixlore.dev>
In-Reply-To: <534800.patch.87a94eca69e5@nixpkgs.nixlore.dev>
References: <534800@nixpkgs.nixlore.dev> <534800.patch.87a94eca69e5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534800#discussion_r3464900035
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/or/ory-talos/package.nix b/pkgs/by-name/or/ory-talos/package.nix
> @@ -0,0 +1,89 @@
> [...]
> +    "-s"
> +    "-X github.com/ory/talos/internal/version.Version=${finalAttrs.src.tag}"
> +    "-X github.com/ory/talos/internal/version.Commit=${finalAttrs.src.rev}"
> +  ];
> +  nativeBuildInputs = [ installShellFiles ];
> +  preBuild = ''
> +    ldflags+=" -X github.com/ory/talos/internal/version.BuildTime=$(cat SOURCE_DATE)"
> +  '';

```suggestion
  preBuild = ''
    ldflags+=" -X github.com/ory/talos/internal/version.BuildTime=1970-01-01T00:00:00Z"
```
this should just be set to the UNIX epoch for reproducible bulids reasons... and this should go in `ldflags`

good idea tho ;)
