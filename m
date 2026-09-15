From: "ereslibre" <ereslibre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fastly: 16.0.0 -> 16.1.0
Date: Tue, 15 Sep 2026 09:00:37 +0000
Message-ID: <563255.rc4013851790@nixpkgs.nixlore.dev>
In-Reply-To: <563255.patch.c78a4b54290f@nixpkgs.nixlore.dev>
References: <563255@nixpkgs.nixlore.dev> <563255.patch.c78a4b54290f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563255#discussion_r4013851790
X-GitHub-Login: ereslibre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fa/fastly/package.nix b/pkgs/by-name/fa/fastly/package.nix
> @@ -1,68 +1,49 @@
> [...]
>      "-X github.com/fastly/cli/pkg/revision.AppVersion=v${finalAttrs.version}"
>      "-X github.com/fastly/cli/pkg/revision.Environment=release"
> -    "-X github.com/fastly/cli/pkg/revision.GoHostOS=${go.GOHOSTOS}"
> -    "-X github.com/fastly/cli/pkg/revision.GoHostArch=${go.GOHOSTARCH}"
>    ];
> -  preBuild = ''
> -    cp ./.fastly/config.toml ./pkg/config/config.toml
> -    ldflags+=" -X github.com/fastly/cli/pkg/revision.GitCommit=$(cat COMMIT)"

Can we keep this one along the `postFetch` so that we have:

```
❯ result/bin/fastly version
Fastly CLI version v16.1.0 (4d64ad6)
Built with go version go1.26.7 linux/amd64 (2026-09-15)
```
