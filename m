From: "TLATER" <TLATER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nushell: mv plugins under by-name/, add nushell.withPlugins via makeBinaryWrapper, add nixos nushell module
Date: Mon, 20 Jul 2026 09:17:33 +0000
Message-ID: <543446.rc3613187738@nixpkgs.nixlore.dev>
In-Reply-To: <543446.patch.885c272a438a@nixpkgs.nixlore.dev>
References: <543446@nixpkgs.nixlore.dev> <543446.patch.885c272a438a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543446#discussion_r3613187738
X-GitHub-Login: TLATER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/nushell.nix b/nixos/modules/programs/nushell.nix
> @@ -0,0 +1,92 @@
> [...]
> +      ++ lib.optional hasSystemConfig systemAutoload;
> +    in
> +    {
> +      environment.systemPackages = packages;
> +
> +      # Link nushell's share directory into the system profile so nushell
> +      # can discover vendor autoload files via XDG_DATA_DIRS.
> +      environment.pathsToLink = lib.optional (hasPlugins || hasSystemConfig) "/share/nushell";

```suggestion
      environment.pathsToLink = [ "/share/nushell" ];
```

... maybe? I don't see a reason not to just support this.
