From: "TLATER" <TLATER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nushell: mv plugins under by-name/, add nushell.withPlugins via makeBinaryWrapper, add nixos nushell module
Date: Mon, 20 Jul 2026 08:44:52 +0000
Message-ID: <543446.rc3612995536@nixpkgs.nixlore.dev>
In-Reply-To: <543446.patch.885c272a438a@nixpkgs.nixlore.dev>
References: <543446@nixpkgs.nixlore.dev> <543446.patch.885c272a438a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543446#discussion_r3612995536
X-GitHub-Login: TLATER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/nushell.nix b/nixos/modules/programs/nushell.nix
> @@ -0,0 +1,92 @@
> [...]
> +
> +        Plugins are co-located with the `nu` binary and auto-registered via
> +        nushell's vendor autoload on the first *interactive* launch.
> +        See https://www.nushell.sh/book/configuration.html#detailed-configuration-startup-process.
> +      '';
> +    };
> +
> +    shellAliases = lib.mkOption {

Do we need to port these from home-manager? Users can set these in `config.nu`.

If you want to make the system-wide autoloads configurable, I think it'd be cleaner to just document that users can add arbitrary autoloads to a package that stores them in `share/nushell/vendor/autoload` and add it to `environment.systemPackages`.

If you're feeling cute, you could add:

```nix
{
  autoloads = lib.mkOption {
    type = types.attrsOf types.str;
    example = ''
      {
        "01-aliases" = "alias ll = ls -l";
      }
    '';
  };
}
```

... or such, and just dump the strings to files in the final package set. Ideally actually accept a `types.path`, too.

Hell, you could then implement the plugin autoload *with* this option, allowing users to override it.

There's no reason to special case specifically aliases or add `shellInit` if users can inject arbitrary `nu` via intended APIs instead.
