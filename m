From: "rorosen" <rorosen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/rke2: merge code with nixos/k3s
Date: Wed, 08 Oct 2025 21:13:00 +0000
Message-ID: <447847.rc2415049447@nixpkgs.nixlore.dev>
In-Reply-To: <447847.patch.ac4abf7f7ba9@nixpkgs.nixlore.dev>
References: <447847@nixpkgs.nixlore.dev> <447847.patch.ac4abf7f7ba9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447847#discussion_r2415049447
X-GitHub-Login: rorosen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/cluster/rancher/rke2.nix b/nixos/modules/services/cluster/rancher/rke2.nix
> @@ -0,0 +1,131 @@
> [...]
> +
> +    extraBinFlags =
> +      (lib.optional (cfg.cni != null) "--cni=${cfg.cni}")
> +      ++ (lib.optional cfg.cisHardening "--profile=${
> +        if cfg.package.version >= "1.25" then
> +          "cis"
> +        else if cfg.package.version >= "1.23" then
> +          "cis-1.23"

One last thing

```suggestion
        if lib.versionAtLeast cfg.package.version "1.25" then
          "cis"
        else if lib.versionAtLeast cfg.package.version "1.23" then
          "cis-1.23"
```
