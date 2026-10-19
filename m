From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bum: init at 2.3
Date: Mon, 19 Oct 2026 22:09:20 +0000
Message-ID: <504310.rc4319379798@nixpkgs.nixlore.dev>
In-Reply-To: <504310.rc4315901221@nixpkgs.nixlore.dev>
References: <504310@nixpkgs.nixlore.dev> <504310.rc4315901221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504310#discussion_r4319379798
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bu/bum/package.nix b/pkgs/by-name/bu/bum/package.nix
> @@ -0,0 +1,73 @@
> [...]
> +  ];
> +
> +  nativeBuildInputs = [
> +    autoreconfHook
> +    makeWrapper
> +  ];
> +
> +  # Some upstream zsh scripts lack a shebang, so add one for patchShebangs

Yes.  Upstream installs them through `dist_bin_SCRIPTS`, so they end up in `bin` as git subcommands that git runs directly, for example `git rma` runs `git-rma`.  For a file without a shebang, git falls back to `/bin/sh`, but these scripts are written for zsh, so the missing shebangs look like an upstream oversight.  Adding one lets patchShebangs point them at zsh.
