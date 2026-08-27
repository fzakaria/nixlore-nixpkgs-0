From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/hddtemp: fix start script to work with strictShellChecks enabled
Date: Thu, 27 Aug 2026 07:53:58 +0000
Message-ID: <469112.rc3869780585@nixpkgs.nixlore.dev>
In-Reply-To: <469112.patch.f95f5b2a4945@nixpkgs.nixlore.dev>
References: <469112@nixpkgs.nixlore.dev> <469112.patch.f95f5b2a4945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469112#discussion_r3869780585
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/hddtemp.nix b/nixos/tests/hddtemp.nix
> @@ -0,0 +1,42 @@
> [...]
> +  };
> +
> +  nodes.machine =
> +    { config, pkgs, ... }:
> +    {
> +      virtualisation.qemu.options = [
> +        "-drive file=${ideDisk},format=raw,if=ide,media=disk,snapshot=on"
> +      ];

Probably not needed if we're never going to write there.

```suggestion
{
  name = "hddtemp";
  meta = {
    inherit (pkgs.hddtemp.meta) maintainers;
  };

  nodes.machine =
    { config, pkgs, ... }:
    {
      virtualisation.qemu.options = [
        "-drive file=${pkgs.emptyFile},format=raw,if=ide,media=disk,snapshot=on"
      ];
```
