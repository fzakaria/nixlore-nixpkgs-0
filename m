From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc/using/configuration: document NIXPKGS_CONFIG lookup order
Date: Mon, 04 May 2026 13:36:03 +0000
Message-ID: <515272.rc3181915963@nixpkgs.nixlore.dev>
In-Reply-To: <515272.rc3172725016@nixpkgs.nixlore.dev>
References: <515272@nixpkgs.nixlore.dev> <515272.rc3172725016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515272#discussion_r3181915963
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/using/configuration.chapter.md b/doc/using/configuration.chapter.md
> @@ -31,6 +31,8 @@ Unfree software is not tested or built in Nixpkgs continuous integration, and th
>  Most unfree licenses prohibit either executing or distributing the software.
>  :::
> 
> +The configuration file location can be overridden by setting `NIXPKGS_CONFIG` to a file path. Nixpkgs looks at `$NIXPKGS_CONFIG` first (only if it is set and points to an existing file), then `~/.config/nixpkgs/config.nix`, then the legacy `~/.nixpkgs/config.nix`, and finally falls back to an empty configuration. On NixOS, `NIXPKGS_CONFIG` is set system-wide to `/etc/nix/nixpkgs-config.nix` so that administrators can drop a single file there that user-level invocations of `nix-env`, `nix-shell`, etc. will pick up; the file is not generated automatically, and the [`nixpkgs.config`](https://nixos.org/manual/nixos/stable/options#opt-nixpkgs.config) NixOS option only affects the system Nixpkgs evaluation. This mechanism applies to non-flake usage (channels, `<nixpkgs>`); within a flake, configuration is passed directly when importing `nixpkgs`.

Implemented suggestion, added line for flakes
