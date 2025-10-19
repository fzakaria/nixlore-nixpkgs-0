From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/flood: add runDir option
Date: Sun, 19 Oct 2025 15:37:29 +0000
Message-ID: <453550.rc2443367215@nixpkgs.nixlore.dev>
In-Reply-To: <453550.patch.5f51c3c358e1@nixpkgs.nixlore.dev>
References: <453550@nixpkgs.nixlore.dev> <453550.patch.5f51c3c358e1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453550#discussion_r2443367215
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/torrent/flood.nix b/nixos/modules/services/torrent/flood.nix
> @@ -30,6 +30,13 @@ in
>        default = "localhost";
>        example = "::";
>      };
> +    runDir = lib.mkOption {

Could this be renamed to something like `stateDir` to avoid confusion with `XDG_RUNTIME_DIR`/`RuntimeDirectory` meant for ephemeral items?

Edit: just noticed that the main executable uses the `--rundir` flag. Feel free to ignore this comment if you think more people using the module will be familiar with flood's cli flags.
