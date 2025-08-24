From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nixos-containers: actually eliminate costs if no containers are used
Date: Sun, 24 Aug 2025 17:46:23 +0000
Message-ID: <427001.rc2296749998@nixpkgs.nixlore.dev>
In-Reply-To: <427001.patch.29be71ca4946@nixpkgs.nixlore.dev>
References: <427001@nixpkgs.nixlore.dev> <427001.patch.29be71ca4946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427001#discussion_r2296749998
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/nixos-containers.nix b/nixos/modules/virtualisation/nixos-containers.nix
> @@ -939,7 +940,16 @@ in
> [...]
> -        mkMerge (mapAttrsToList mapper config.containers);
> +        [
> +          (mkMerge (mapAttrsToList mapper config.containers))
> +          {
> +            assertion =
> +              (lib.filterAttrs (
> +                n: v: (lib.strings.hasPrefix "container@" n) && v.wantedBy != [ ] && !config.boot.enableContainers
> +              ) config.systemd.services) == { };

I think that since this assertion was based on the misunderstanding of the workflow being talked about, we can drop it as being a very marginal case.

But if we were to keep it, maybe:

```suggestion
            assertion =
              !config.boot.enableContainers ->
              !(any (lib.strings.hasPrefix "container@") (attrNames config.systemd.services));
```

This is simpler and should be more efficient, although I don’t think the perf here will be a big deal since *n* is small. I don’t think we need to condition on `wantedBy`, but I think we’d also need to catch `systemd.targets.*.wants = [ "container@foo.service" ];`. Again, though, I think we can skip this.
