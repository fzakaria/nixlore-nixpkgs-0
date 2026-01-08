From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fzf-zsh-plugin: init at 1.0.0-unstable-2025-12-15
Date: Thu, 08 Jan 2026 20:32:35 +0000
Message-ID: <477783.rc2673800912@nixpkgs.nixlore.dev>
In-Reply-To: <477783.patch.9e2f7f604240@nixpkgs.nixlore.dev>
References: <477783@nixpkgs.nixlore.dev> <477783.patch.9e2f7f604240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477783#discussion_r2673800912
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fz/fzf-zsh-plugin/package.nix b/pkgs/by-name/fz/fzf-zsh-plugin/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +    bash
> +    zsh
> +  ];
> +
> +  installPhase = ''
> +    runHook preInstall
> +    install -D fzf-settings.zsh $out/share/zsh/${pname}/fzf-settings.zsh
> +    install -D fzf-zsh-plugin.plugin.zsh $out/share/zsh/${pname}/fzf-zsh-plugin.plugin.zsh

```suggestion
    install -D fzf-settings.zsh $out/share/zsh/fzf-zsh-plugin/fzf-settings.zsh
    install -D fzf-zsh-plugin.plugin.zsh $out/share/zsh/fzf-zsh-plugin/fzf-zsh-plugin.plugin.zsh
```
using pname like this is an anti pattern
