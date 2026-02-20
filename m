From: "leana8959" <leana8959@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] command-not-found: enable and default to channel release's dbPath
Date: Fri, 20 Feb 2026 11:24:27 +0000
Message-ID: <489532.rc2832747803@nixpkgs.nixlore.dev>
In-Reply-To: <489532.rc2830840838@nixpkgs.nixlore.dev>
References: <489532@nixpkgs.nixlore.dev> <489532.rc2830840838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489532#discussion_r2832747803
X-GitHub-Login: leana8959
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/command-not-found/command-not-found.nix b/nixos/modules/programs/command-not-found/command-not-found.nix
> @@ -38,47 +38,57 @@ in
> [...]
> -      command_not_found_handle() {
> -        '${commandNotFound}/bin/command-not-found' "$@"
> -      }
> -    '';
> +  config = lib.mkMerge [
> +    {
> +      programs.command-not-found = {
> +        enable = lib.mkDefault (builtins.pathExists cfg.dbPath);

~~I'm afraid yes, I just checked nix's documentation and this fits the description of what IFD is.~~ See the reply below.

I heard that IFD is disabled to make hydra work better. Does that constraint apply to NixOS as well?
