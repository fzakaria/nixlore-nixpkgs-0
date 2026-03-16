From: "rti" <rti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] writeShellApplication: fix inheritPath without runtimeInputs
Date: Mon, 16 Mar 2026 04:34:20 +0000
Message-ID: <499462.rc2938093684@nixpkgs.nixlore.dev>
In-Reply-To: <499462.rc2929124839@nixpkgs.nixlore.dev>
References: <499462@nixpkgs.nixlore.dev> <499462.rc2929124839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499462#discussion_r2938093684
X-GitHub-Login: rti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/trivial-builders/default.nix b/pkgs/build-support/trivial-builders/default.nix
> @@ -356,9 +356,11 @@ rec {
> [...]
>        )
> -      + lib.optionalString (runtimeInputs != [ ]) ''
> +      + ''
>  
> -        export PATH="${lib.makeBinPath runtimeInputs}${lib.optionalString inheritPath ":$PATH"}"
> +        export PATH="${
> +          lib.optionalString (runtimeInputs != [ ]) (lib.makeBinPath runtimeInputs)
> +        }${lib.optionalString inheritPath ":$PATH"}"

Yes, absolutely. Good catch. Thanks. Fixed.
