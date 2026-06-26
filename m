From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bitwarden-desktop: 2026.5.0 -> 2026.6.0, migrated to finalAttrs
Date: Fri, 26 Jun 2026 01:21:25 +0000
Message-ID: <535399.rc3478641917@nixpkgs.nixlore.dev>
In-Reply-To: <535399.rc3478587554@nixpkgs.nixlore.dev>
References: <535399@nixpkgs.nixlore.dev> <535399.rc3478587554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535399#discussion_r3478641917
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bi/bitwarden-desktop/package.nix b/pkgs/by-name/bi/bitwarden-desktop/package.nix
> @@ -70,6 +63,7 @@ buildNpmPackage rec {
>    '';
>  
>    nodejs = nodejs_22;
> +  electron = electron_41;

`override` already works because it works on the function args, whereas `overrideAttrs` works on the derivation attrs (and would not normally be expected to work for overriding dependencies). So it’s fine in the `let`. Of course it would be `bitwarden-desktop.override { electron_41 = whatever }`, since, again, it’s the fn params. The `let` is just for convenience when updating the input param to not have to update N references to it electron_39→electron_41.
