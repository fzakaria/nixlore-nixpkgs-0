From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] nixos/tests: implement X11 for nspawn; nixos/tests/firefox*: migrate to nspawn
Date: Fri, 09 Oct 2026 20:59:49 +0000
Message-ID: <543078.rc4234507691@nixpkgs.nixlore.dev>
In-Reply-To: <543078.patch.8a8d00e90ea6@nixpkgs.nixlore.dev>
References: <543078@nixpkgs.nixlore.dev> <543078.patch.8a8d00e90ea6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543078#discussion_r4234507691
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/testing/driver-configuration.nix b/nixos/lib/testing/driver-configuration.nix
> @@ -32,8 +35,24 @@ in
> [...]
> +          vms = nodeConfigurationAttrs { };
> +          containers = nodeConfigurationAttrs {
> +            vnc = lib.mkOption {
> +              internal = true;
> +              default = null;
> +              type = types.nullOr (
> +                types.submodule {
> +                  options = lib.genAttrs [ "server" "viewer" ] (

nit, feel free to disregard: Is this loop really worth it vs just writing 2 `mkOptions`?
