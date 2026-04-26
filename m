From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] vimPluginsUpdater: generate plugin licenses
Date: Sun, 26 Apr 2026 17:50:23 +0000
Message-ID: <513747.rc3143888054@nixpkgs.nixlore.dev>
In-Reply-To: <513747.patch.544cc616d80c@nixpkgs.nixlore.dev>
References: <513747@nixpkgs.nixlore.dev> <513747.patch.544cc616d80c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513747#discussion_r3143888054
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/nixpkgs-plugin-update/nixpkgs-plugin-update/src/nixpkgs_plugin_update/__init__.py b/pkgs/development/python-modules/nixpkgs-plugin-update/nixpkgs-plugin-update/src/nixpkgs_plugin_update/__init__.py
> @@ -234,14 +234,19 @@ def prefetch(self, ref: str) -> str:
>  
>      def as_nix(self, plugin: "Plugin") -> str:
>          ref_attr = (
> -            f'tag = "{plugin.tag}";' if plugin.tag is not None else f'rev = "{plugin.commit}";'
> +            f'tag = "{plugin.tag}";'
> +            if plugin.tag is not None
> +            else f'rev = "{plugin.commit}";'

Please run `ruff format` on this (as a separate commit)
