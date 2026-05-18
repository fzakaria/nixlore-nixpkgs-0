From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] kibot: init at 1.8.5
Date: Mon, 18 May 2026 21:00:27 +0000
Message-ID: <505852.rc3262111111@nixpkgs.nixlore.dev>
In-Reply-To: <505852.patch.21302d533131@nixpkgs.nixlore.dev>
References: <505852@nixpkgs.nixlore.dev> <505852.patch.21302d533131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505852#discussion_r3262111111
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ki/kicad/base.nix b/pkgs/by-name/ki/kicad/base.nix
> @@ -89,7 +89,17 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +    if stable && !testing then
> +      [
> +        # don't throw non-zero error codes when working with zipped stlZ files
> +        # (upstreamed into Kicad 10: https://gitlab.com/kicad/code/kicad/-/merge_requests/2531)
> +        ./uncompress.patch
> +      ]
> +    else
> +      [ ]

Don't we need a condition based on version so that only 9 gets this?
