From: "katexochen" <katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/garm: init
Date: Fri, 28 Aug 2026 06:51:13 +0000
Message-ID: <554709.rc3878517067@nixpkgs.nixlore.dev>
In-Reply-To: <554709.rc3871977935@nixpkgs.nixlore.dev>
References: <554709@nixpkgs.nixlore.dev> <554709.rc3871977935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554709#discussion_r3878517067
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/garm-incus.nix b/nixos/tests/garm-incus.nix
> @@ -0,0 +1,348 @@
> [...]
> +# container image, the runner registers with Gitea and executes a workflow.
> +# Everything runs offline: instead of fetching the runner release info and
> +# binary from gitea.com, a stub serves the gitea-actions-runner package.
> +
> +{ lib, pkgs, ... }:
> +
> +let
> +  releases = import ../release.nix {

I don't think the container images are in pkgs, are they? I took inspiration on the lxc/incus tests:

```
nixos/tests/lxd-image-server.nix
nixos/tests/lxc/default.nix
nixos/tests/incus/incus-tests-module.nix
```
