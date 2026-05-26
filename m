From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tmux: 3.6a -> 3.7
Date: Tue, 26 May 2026 10:14:43 +0000
Message-ID: <522296.rc3303027732@nixpkgs.nixlore.dev>
In-Reply-To: <522296.rc3302500448@nixpkgs.nixlore.dev>
References: <522296@nixpkgs.nixlore.dev> <522296.rc3302500448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522296#discussion_r3303027732
X-GitHub-Login: afh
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

Valid point the use of `curl` and `jq` in the updateScript wasn't pure, I've remedied that.

Adding `-version=unstable` as `extraArgs` to the nix-update-script does not address the issue as the [underlying version comparison](https://github.com/Mic92/nix-update/blob/main/nix_update/version_compare.py) considers 3.6 to be newer than 3.6a 🫤
