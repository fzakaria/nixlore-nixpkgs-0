From: "mcuste" <mcuste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flytectl: init at 0.9.8
Date: Fri, 08 Aug 2025 19:27:26 +0000
Message-ID: <432031.rc2263838666@nixpkgs.nixlore.dev>
In-Reply-To: <432031.rc2263646947@nixpkgs.nixlore.dev>
References: <432031@nixpkgs.nixlore.dev> <432031.rc2263646947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432031#discussion_r2263838666
X-GitHub-Login: mcuste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/flytectl/package.nix b/pkgs/by-name/fl/flytectl/package.nix
> @@ -0,0 +1,62 @@
> [...]
> +    "-X github.com/flyteorg/flyte/flytestdlib/version.Version=v${version}"
> +    "-X github.com/flyteorg/flyte/flytestdlib/version.Build=${src.rev}"
> +    "-X github.com/flyteorg/flyte/flytestdlib/version.BuildTime=1970-01-01"
> +  ];
> +
> +  nativeBuildInputs = [ installShellFiles ];
> +
> +  doCheck = false;

The tests indeed require network and file system access, for example [here](https://github.com/flyteorg/flyte/blob/640ad57cd173f868351badfdab483a9bbf48973f/flytectl/pkg/docker/docker_util_test.go#L33).

Just added the comment, thanks for pointing it out :pray:
