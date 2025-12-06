From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] knot-resolver{,-manager}_6: init at 6.0.16 and nixos/knot-resolver: init
Date: Sat, 06 Dec 2025 07:19:50 +0000
Message-ID: <463467.rc2594621445@nixpkgs.nixlore.dev>
In-Reply-To: <463467.patch.fd66108af069@nixpkgs.nixlore.dev>
References: <463467@nixpkgs.nixlore.dev> <463467.patch.fd66108af069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463467#discussion_r2594621445
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/kresd.nix b/nixos/modules/services/networking/kresd.nix
> @@ -134,6 +135,9 @@ in
>  
>    ###### implementation
>    config = lib.mkIf cfg.enable {
> +    assertions = lib.optionals (lib.versions.major cfg.package.version > 5) [

> error: cannot compare an integer with a string

simply enabling kresd fails eval now, e.g.
```
$ nix-instantiate --eval  --expr '((import ./. {}).nixos { services.kresd.enable = true; }).config.system.build.toplevel'

error:
...
       … while calling the 'lessThan' builtin
         at /home/colin/nixpkgs/nixos/modules/services/networking/kresd.nix:138:72:
          137|   config = lib.mkIf cfg.enable {
          138|     assertions = lib.optionals (lib.versions.major cfg.package.version > 5) [
             |                                                                        ^
          139|       "services.kresd only works with knot-resolver 5. Please use services.knot-resolver for knot-resolver 6 and newer."

       error: cannot compare an integer with a string
```
