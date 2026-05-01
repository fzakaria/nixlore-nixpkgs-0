From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc/using/configuration: document NIXPKGS_CONFIG lookup order
Date: Fri, 01 May 2026 09:21:29 +0000
Message-ID: <515272.rc3172725016@nixpkgs.nixlore.dev>
In-Reply-To: <515272.patch.39f064f0e367@nixpkgs.nixlore.dev>
References: <515272@nixpkgs.nixlore.dev> <515272.patch.39f064f0e367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515272#discussion_r3172725016
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/using/configuration.chapter.md b/doc/using/configuration.chapter.md
> @@ -31,6 +31,8 @@ Unfree software is not tested or built in Nixpkgs continuous integration, and th
>  Most unfree licenses prohibit either executing or distributing the software.
>  :::
> 
> +The configuration file location can be overridden by setting `NIXPKGS_CONFIG` to a file path. Nixpkgs looks at `$NIXPKGS_CONFIG` first (only if it is set and points to an existing file), then `~/.config/nixpkgs/config.nix`, then the legacy `~/.nixpkgs/config.nix`, and finally falls back to an empty configuration. On NixOS, `NIXPKGS_CONFIG` is set system-wide to `/etc/nix/nixpkgs-config.nix` so that administrators can drop a single file there that user-level invocations of `nix-env`, `nix-shell`, etc. will pick up; the file is not generated automatically, and the [`nixpkgs.config`](https://nixos.org/manual/nixos/stable/options#opt-nixpkgs.config) NixOS option only affects the system Nixpkgs evaluation. This mechanism applies to non-flake usage (channels, `<nixpkgs>`); within a flake, configuration is passed directly when importing `nixpkgs`.

We like to keep doc sentences short for scannability.

I would break this down into ordered bullet points, because you are describing an ordered sequence.
Short sentences are usually easier to approach for people.

> Set `NIXPKGS_CONFIG` to override the configuration file location. Nixpkgs resolves the config in this order:
>
> 1. `$NIXPKGS_CONFIG`, if set and the file exists.
> 2. `~/.config/nixpkgs/config.nix`.
> 3. `~/.nixpkgs/config.nix` (legacy).
> 4. Empty configuration.
>
> .... (Some more details) ...
> On NixOS, NIXPKGS_CONFIG points to /etc/nix/nixpkgs-config.nix system-wide. Drop a file there to apply 
> configuration to nix-env, nix-shell, and other user-level commands. NixOS does not create this file. The 
> [nixpkgs.config](https://nixos.org/manual/nixos/stable/options#opt-nixpkgs.config) option only affects the system evaluation.
> Maybe one more sentence about flakes / non-flakes?
