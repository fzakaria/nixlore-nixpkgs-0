From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixpkgs-plugin-update: updated plugin versioning; vimPlugins: update on 2025-12-15
Date: Sat, 13 Dec 2025 17:26:23 +0000
Message-ID: <470251.rc2616427449@nixpkgs.nixlore.dev>
In-Reply-To: <470251.patch.4a660f857d4f@nixpkgs.nixlore.dev>
References: <470251@nixpkgs.nixlore.dev> <470251.patch.4a660f857d4f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470251#discussion_r2616427449
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/nixpkgs-plugin-update/nixpkgs-plugin-update/src/nixpkgs_plugin_update/__init__.py b/pkgs/development/python-modules/nixpkgs-plugin-update/nixpkgs-plugin-update/src/nixpkgs_plugin_update/__init__.py
> @@ -419,13 +533,9 @@ def get_current_plugins(
> [...]
>  
> -            # https://github.com/NixOS/nixpkgs/blob/8a335419/pkgs/applications/editors/neovim/build-neovim-plugin.nix#L36
> -            # https://github.com/NixOS/nixpkgs/pull/344478#discussion_r1786646055
> -            version = re.search(r"\d\d\d\d-\d\d?-\d\d?", attr["version"])
> -            if version is None:
> -                raise ValueError(f"Cannot parse version: {attr['version']}")
> -            date = datetime.strptime(version.group(), "%Y-%m-%d")
> +            date, last_tag = Plugin._parse_version_string(version_str)

If you are using this method outside of its class, you probably want to make it public


```suggestion
            date, last_tag = Plugin.parse_version_string(version_str)
```
