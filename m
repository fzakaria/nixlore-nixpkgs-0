From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] writeShellApplication: fix inheritPath without runtimeInputs
Date: Fri, 13 Mar 2026 05:22:41 +0000
Message-ID: <499462.rc2929124839@nixpkgs.nixlore.dev>
In-Reply-To: <499462.patch.3c031f3f8a18@nixpkgs.nixlore.dev>
References: <499462@nixpkgs.nixlore.dev> <499462.patch.3c031f3f8a18@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499462#discussion_r2929124839
X-GitHub-Login: jfly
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

Won't this include an unnecessary `:` if runtimeInputs is empty and inheritPath is true?
