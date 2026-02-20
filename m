From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] command-not-found: enable and default to channel release's dbPath
Date: Fri, 20 Feb 2026 00:47:30 +0000
Message-ID: <489532.rc2830840838@nixpkgs.nixlore.dev>
In-Reply-To: <489532.patch.93e8c9e165be@nixpkgs.nixlore.dev>
References: <489532@nixpkgs.nixlore.dev> <489532.patch.93e8c9e165be@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489532#discussion_r2830840838
X-GitHub-Login: SuperSandro2000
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

Is that IFD import-from-derivation?
