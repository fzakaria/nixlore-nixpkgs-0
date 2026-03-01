From: "iamanaws" <iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ory-hydra: init at 25.4.0
Date: Sun, 01 Mar 2026 18:45:02 +0000
Message-ID: <495436.rc2869645904@nixpkgs.nixlore.dev>
In-Reply-To: <495436.patch.e633d97804be@nixpkgs.nixlore.dev>
References: <495436@nixpkgs.nixlore.dev> <495436.patch.e633d97804be@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495436#discussion_r2869645904
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/or/ory-hydra/package.nix b/pkgs/by-name/or/ory-hydra/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +  subPackages = [ "." ];
> +
> +  ldflags = [
> +    "-s"
> +    "-w"
> +    "-X github.com/ory/hydra/v2/driver/config.Version=v${finalAttrs.version}"
> +    "-X github.com/ory/hydra/v2/driver/config.Commit=${finalAttrs.src.rev}"
> +  ];

`-s` implies `-w` http://tip.golang.org/doc/go1.22#linker

```suggestion
  ldflags = [
    "-s"
    "-X github.com/ory/hydra/v2/driver/config.Version=v${finalAttrs.version}"
    "-X github.com/ory/hydra/v2/driver/config.Commit=${finalAttrs.src.rev}"
  ];
```
