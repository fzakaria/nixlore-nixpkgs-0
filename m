From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixdatifier, nixdatifier-cli: init at 2.2.0
Date: Thu, 15 Oct 2026 11:40:22 +0000
Message-ID: <574161.rc4282497292@nixpkgs.nixlore.dev>
In-Reply-To: <574161.patch.3398c5c9f51d@nixpkgs.nixlore.dev>
References: <574161@nixpkgs.nixlore.dev> <574161.patch.3398c5c9f51d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574161#discussion_r4282497292
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixdatifier-cli/package.nix b/pkgs/by-name/ni/nixdatifier-cli/package.nix
> @@ -0,0 +1,111 @@
> [...]
> +    for shell in bash zsh fish; do
> +      ${lib.getExe bash} contents/tools/sh/nixdatifier completion $shell > nixdatifier.$shell
> +    done
> +    installShellCompletion --cmd nixdatifier \
> +      --bash nixdatifier.bash --zsh nixdatifier.zsh --fish nixdatifier.fish
> +    # Appended, so the nix and sudo already on the system always win.
> +    for helper in "$dest"/contents/tools/sh/*; do
> +      if [ -f "$helper" ] && [ -x "$helper" ]; then

```suggestion
      if [[ -x "$helper" ]]; then
```
