From: "bartoostveen" <bartoostveen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-pages.services.default: init
Date: Sat, 29 Aug 2026 21:22:52 +0000
Message-ID: <554366.rc3887715051@nixpkgs.nixlore.dev>
In-Reply-To: <554366.patch.775afc1dbc04@nixpkgs.nixlore.dev>
References: <554366@nixpkgs.nixlore.dev> <554366.patch.775afc1dbc04@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554366#discussion_r3887715051
X-GitHub-Login: bartoostveen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/git-pages/service.nix b/pkgs/by-name/gi/git-pages/service.nix
> @@ -0,0 +1,95 @@
> [...]
> +      description = "Path to secrets.toml";
> +      default = null;
> +      type = lib.types.nullOr lib.types.str;
> +    };
> +
> +    settings = lib.mkOption {
> +      type = settingsFormat.type;
> +      description = "Settings to set in git-pages.toml. See https://codeberg.org/git-pages/git-pages";

IMO we should direct consumers to the actual documentation, not the git repo, but again, just nitpicking here.

```suggestion
      description = ''
        Settings to set in config.toml.

        ::: {.note}
        See the [git-pages documentation](https://git-pages.org/running-a-server/#configuration) on configuring the server.
        :::
      '';
```
