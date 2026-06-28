From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tmux: 3.6a -> 3.7
Date: Sun, 28 Jun 2026 21:57:16 +0000
Message-ID: <522296.rc3488597087@nixpkgs.nixlore.dev>
In-Reply-To: <522296.patch.2b54fe9cd4d0@nixpkgs.nixlore.dev>
References: <522296@nixpkgs.nixlore.dev> <522296.patch.2b54fe9cd4d0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522296#discussion_r3488597087
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tm/tmux/package.nix b/pkgs/by-name/tm/tmux/package.nix
> @@ -99,7 +90,10 @@ stdenv.mkDerivation (finalAttrs: {
>            ln -sv ${ncurses}/share/terminfo/t/{tmux,tmux-256color,tmux-direct} $out/share/terminfo/t
>          ''
>      );
> -    updateScript = nix-update-script { };
> +    updateScript = writeShellScript "update-tmux" ''
> +      latest=$(${lib.getExe curl} -s https://api.github.com/repos/tmux/tmux/releases/latest | ${lib.getExe jq} -r .tag_name)

```suggestion
      latest=$(${lib.getExe curl} -s ${GITHUB_TOKEN:+" -u \":$GITHUB_TOKEN\""} https://api.github.com/repos/tmux/tmux/releases/latest | ${lib.getExe jq} -r .tag_name)
```
