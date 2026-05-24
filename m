From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/autokuma: init module
Date: Sun, 24 May 2026 19:43:21 +0000
Message-ID: <509610.rc3295205827@nixpkgs.nixlore.dev>
In-Reply-To: <509610.patch.2d25e7db1721@nixpkgs.nixlore.dev>
References: <509610@nixpkgs.nixlore.dev> <509610.patch.2d25e7db1721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509610#discussion_r3295205827
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/autokuma.nix b/nixos/modules/services/monitoring/autokuma.nix
> @@ -0,0 +1,198 @@
> [...]
> +    };
> +    dockerAddToGroups = lib.mkOption {
> +      description = "add autokuma user to docker/podman groups if docker/podman is enabled locally";
> +      default = true;
> +      type = lib.types.bool;
> +    };
> +    staticMonitors = lib.mkOption {
> +      description = "every element of this list is a file, containing an array of static monitors, see https://github.com/BigBoot/AutoKuma/blob/master/monitors for examples. for example `{thefile = [{...}]} is written to a file called `thefile.json`, so if one wants to use the first defined item (e. g. group), one needs to use `\"thefile[0]\"`. this is very jank but autokuma doesn't support anything else afaik";

```suggestion
      description = ''
        Every element of this list is a file, containing an array of static monitors, see <https://github.com/BigBoot/AutoKuma/blob/master/monitors> for examples.

        For example `{ foo = [ { ... } ]; } is written to a file called `foo.json`, so if one wants to use the first defined item (e. g. group), one needs to use `\"foo[0]\"`.
      '';
```
