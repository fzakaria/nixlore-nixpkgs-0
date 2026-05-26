From: "hmenke" <hmenke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tmux: 3.6a -> 3.7
Date: Tue, 26 May 2026 08:51:45 +0000
Message-ID: <522296.rc3302500448@nixpkgs.nixlore.dev>
In-Reply-To: <522296.patch.2b54fe9cd4d0@nixpkgs.nixlore.dev>
References: <522296@nixpkgs.nixlore.dev> <522296.patch.2b54fe9cd4d0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522296#discussion_r3302500448
X-GitHub-Login: hmenke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tm/tmux/package.nix b/pkgs/by-name/tm/tmux/package.nix
> @@ -99,7 +88,10 @@ stdenv.mkDerivation (finalAttrs: {
>            ln -sv ${ncurses}/share/terminfo/t/{tmux,tmux-256color,tmux-direct} $out/share/terminfo/t
>          ''
>      );
> -    updateScript = nix-update-script { };
> +    updateScript = writeShellScript "update-tmux" ''
> +      latest=$(curl -s https://api.github.com/repos/tmux/tmux/releases/latest | jq -r .tag_name)
> +      ${lib.getExe' common-updater-scripts "update-source-version"} tmux "$latest"
> +    '';

How are `curl` and `jq` in the build closure? I think something like this might actually be sufficient, given that upstream does not tag development versions (e.g. release candidates)
```suggestion
    updateScript = nix-update-script { extraArgs = [ "--version=unstable" ]; };
```
