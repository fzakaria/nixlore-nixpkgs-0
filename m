From: "iamanaws" <iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] clippy-copy: init at 1.6.9
Date: Thu, 14 May 2026 00:53:08 +0000
Message-ID: <518816.rc3238324085@nixpkgs.nixlore.dev>
In-Reply-To: <518816.patch.edd5f73d9cbf@nixpkgs.nixlore.dev>
References: <518816@nixpkgs.nixlore.dev> <518816.patch.edd5f73d9cbf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518816#discussion_r3238324085
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/clippy-copy/package.nix b/pkgs/by-name/cl/clippy-copy/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +  ldflags = [
> +    "-s"
> +    "-X=github.com/neilberkman/clippy/cmd/internal/common.Version=${finalAttrs.version}"
> +    "-X=github.com/neilberkman/clippy/cmd/internal/common.Commit=${finalAttrs.src.tag}"
> +    "-X=github.com/neilberkman/clippy/cmd/internal/common.Date=1970-01-01T00:00:00Z"
> +  ];
> +
> +  doCheck = false; # Tests won't run in build environment

```suggestion
  # Tests require access to the system clipboard
  doCheck = false;
```
