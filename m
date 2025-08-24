From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nixos-containers: actually eliminate costs if no containers are used
Date: Sun, 24 Aug 2025 19:29:12 +0000
Message-ID: <427001.rc2296779655@nixpkgs.nixlore.dev>
In-Reply-To: <427001.patch.29be71ca4946@nixpkgs.nixlore.dev>
References: <427001@nixpkgs.nixlore.dev> <427001.patch.29be71ca4946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427001#discussion_r2296779655
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/nixos-containers.nix b/nixos/modules/virtualisation/nixos-containers.nix
> @@ -939,7 +940,15 @@ in
> [...]
>          in
> -        mkMerge (mapAttrsToList mapper config.containers);
> +        [
> +          (mkMerge (mapAttrsToList mapper config.containers))
> +          {
> +            assertion =
> +              !config.boot.enableContainers
> +              -> !(any (lib.strings.hasPrefix "container@") (attrNames config.systemd.services));

If we’re asserting on this I think we need to include the `systemd.targets.*.wants` form too. As I said though, I think this can be dropped, as the use case described involved manually using the command‐line tool, which this wouldn’t catch – if we wanted friendlier messaging around that, we could install a stub `nixos-container` tool that prints an error message when they’re disabled, but I hope that the release note should be sufficient here, as the tool going missing will be obvious.
