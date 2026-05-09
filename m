From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] immichframe: refactor, add updateScript, and 1.0.29.0 -> 1.0.33.0
Date: Sat, 09 May 2026 04:42:06 +0000
Message-ID: <513463.rc3212465842@nixpkgs.nixlore.dev>
In-Reply-To: <513463.rc3209178476@nixpkgs.nixlore.dev>
References: <513463@nixpkgs.nixlore.dev> <513463.rc3209178476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513463#discussion_r3212465842
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/im/immichframe/package.nix b/pkgs/by-name/im/immichframe/package.nix
> @@ -71,10 +53,20 @@ writeShellApplication {
> [...]
> -    exec ${lib.getExe publishApi} "$@"
> +    exec ${lib.getExe api} "$@"
>    '';
>  
> -  passthru.tests = { inherit (nixosTests) immichframe; };
> +  passthru = {
> +    inherit api frontend;
> +    updateScript = _experimental-update-script-combinators.sequence [

IIUC (and I'm new to the update script stuff), `nix-update` is just one tool in our auto-updating toolbelt. In this case, I'm using it *twice*, combined with `_experimental-update-script-combinators.sequence`.

In other words: that's not the command to update the package, it's `nix-shell maintainers/scripts/update.nix --argstr package immichframe`. See https://github.com/NixOS/nixpkgs/blob/d043344a571d679dee9bec94b39c4648aea78d48/pkgs/README.md#L1003 for more info.

Marking this resolved, feel free to reopen to add a new comment if there's more to discuss!
