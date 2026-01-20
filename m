From: "aaronchall" <aaronchall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchsmb: init
Date: Tue, 20 Jan 2026 03:50:27 +0000
Message-ID: <440612.rc2706661011@nixpkgs.nixlore.dev>
In-Reply-To: <440612.patch.3449acf6fad3@nixpkgs.nixlore.dev>
References: <440612@nixpkgs.nixlore.dev> <440612.patch.3449acf6fad3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440612#discussion_r2706661011
X-GitHub-Login: aaronchall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchsmb/default.nix b/pkgs/build-support/fetchsmb/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +      "private"
> +      "varPrefix"
> +    ];
> +    varBase = "NIX${lib.optionalString (varPrefix != null) "_${varPrefix}"}_SMB_PRIVATE_";
> +    privateAttrs = lib.optionalAttrs private {
> +      netrcPhase = ''
> +        if [ -z "''$${varBase}USERNAME" -o -z "''$${varBase}PASSWORD" ]; then
> +          echo "Error: Private fetchFromGitHub requires the nix building process (nix-daemon in multi user mode) to have the ${varBase}USERNAME and ${varBase}PASSWORD env vars set." >&2

I'm not sure this should reference fetchFromGitHub here.
