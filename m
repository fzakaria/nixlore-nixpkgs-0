From: "debtquity" <debtquity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ory-talos: init at 26.2.0
Date: Wed, 24 Jun 2026 20:05:36 +0000
Message-ID: <534800.rc3469933360@nixpkgs.nixlore.dev>
In-Reply-To: <534800.rc3464900035@nixpkgs.nixlore.dev>
References: <534800@nixpkgs.nixlore.dev> <534800.rc3464900035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534800#discussion_r3469933360
X-GitHub-Login: debtquity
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

i just decided to remove it

// before
```
...
talos> Successfully managed to find version 26.2.0 in the output of the command /nix/store/1g1qhb2xhhqajxfk2fpfz5ki5fd3kfjc-talos-26.2.0/bin/talos --version
talos> talos version v26.2.0 (commit: refs/tags/v26.2.0, built: 2026-06-04_13:17:20)
...
```

// after
```
...
talos> Successfully managed to find version 26.2.0 in the output of the command /nix/store/9bhfi2aqw744babw01srcaiwrbhrkqix-talos-26.2.0/bin/talos --version
talos> talos version v26.2.0 (commit: refs/tags/v26.2.0, built: unknown)
...
```
