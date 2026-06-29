From: "amadejkastelic" <amadejkastelic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] folo: 0.6.3 -> 1.10.0; add nix-update-script
Date: Mon, 29 Jun 2026 15:53:49 +0000
Message-ID: <442838.rc3493001752@nixpkgs.nixlore.dev>
In-Reply-To: <442838.rc3488425005@nixpkgs.nixlore.dev>
References: <442838@nixpkgs.nixlore.dev> <442838.rc3488425005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442838#discussion_r3493001752
X-GitHub-Login: amadejkastelic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fo/folo/package.nix b/pkgs/by-name/fo/folo/package.nix
> @@ -109,24 +115,34 @@ stdenv.mkDerivation rec {
> [...]
>    '';
>  
> +  passthru.updateScript = nix-update-script {
> +    extraArgs = [
> +      "--version-regex"
> +      "^desktop/v([0-9]+\\.[0-9]+\\.[0-9]+)$"
> +    ];
> +  };

The update script works for me:
```
nixpkgs on  folo-bump:master [≡⇡] via  impure (nix-shell-env) took 3s 
› nix-shell maintainers/scripts/update.nix --argstr package folo

Going to be running update for following packages:
 - folo-1.10.0

Press Enter key to continue...

Running update for:
Enqueuing group of 1 packages
 - folo-1.10.0: UPDATING ...
 - folo-1.10.0: DONE.

Packages updated!
```
