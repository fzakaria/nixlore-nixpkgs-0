From: "phaer" <phaer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/etesync-dav: Declarative options
Date: Thu, 26 Feb 2026 19:38:25 +0000
Message-ID: <450932.rc2860944677@nixpkgs.nixlore.dev>
In-Reply-To: <450932.patch.ae6371d0bed0@nixpkgs.nixlore.dev>
References: <450932@nixpkgs.nixlore.dev> <450932.patch.ae6371d0bed0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450932#discussion_r2860944677
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/etesync-dav.nix b/nixos/modules/services/misc/etesync-dav.nix
> @@ -11,6 +11,21 @@ in
>    options.services.etesync-dav = {
>      enable = lib.mkEnableOption "etesync-dav, end-to-end encrypted sync for contacts, calendars and tasks";
>  
> +    package = lib.mkPackageOption pkgs "etesync-dav" { };
> +
> +    dataDir = lib.mkOption {
> +      type = lib.types.str // {
> +        check =

Could you explain what the use-case for a dataDir option with a custom check that it still lives in /var/lib is?
Is that something you actually need and that and that warrants the bit of overhead here?

Users with exotic needs could set ETESYNC_DATA_DIR and StateDirectory manually. 
And for a generic solution, other paths might be desired
