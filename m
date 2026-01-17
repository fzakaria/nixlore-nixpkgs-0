From: "anthonyroussel" <anthonyroussel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] add openziti's ziti and ziti-edge-tunnel programs
Date: Sat, 17 Jan 2026 02:02:14 +0000
Message-ID: <453502.rc2700539729@nixpkgs.nixlore.dev>
In-Reply-To: <453502.patch.3614333a2120@nixpkgs.nixlore.dev>
References: <453502@nixpkgs.nixlore.dev> <453502.patch.3614333a2120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453502#discussion_r2700539729
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/zi/ziti/package.nix b/pkgs/by-name/zi/ziti/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +    "router"
> +  ];
> +
> +  ldflags = [
> +    "-s"
> +    "-w"
> +    "-X github.com/openziti/ziti/common/version.Version=v${finalAttrs.version}"
> +    "-X github.com/openziti/ziti/common/version.Revision=v${finalAttrs.version}"

```suggestion
    "-X github.com/openziti/ziti/common/version.Version=v${finalAttrs.version}"
    "-X github.com/openziti/ziti/common/version.Revision=v${finalAttrs.src.rev}"
    "-X github.com/openziti/ziti/common/version.BuildDate=1970-01-01T00:00:00Z"
```

We can set `version.BuildDate` to 1970-01-01 as standard date for reproducible builds.

For `version.Revision`, I think we can use `finalAttrs.src.rev`.
