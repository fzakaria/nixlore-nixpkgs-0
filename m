From: "rti" <rti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] writeShellApplication: fix inheritPath without runtimeInputs
Date: Mon, 16 Mar 2026 07:50:05 +0000
Message-ID: <499462.rc2938691166@nixpkgs.nixlore.dev>
In-Reply-To: <499462.rc2938483296@nixpkgs.nixlore.dev>
References: <499462@nixpkgs.nixlore.dev> <499462.rc2938483296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499462#discussion_r2938691166
X-GitHub-Login: rti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/trivial-builders/default.nix b/pkgs/build-support/trivial-builders/default.nix
> @@ -356,10 +356,17 @@ rec {
> [...]
> -        export PATH="${lib.makeBinPath runtimeInputs}${lib.optionalString inheritPath ":$PATH"}"
> +        export PATH="${
> +          lib.optionalString (runtimeInputs != [ ]) (lib.makeBinPath runtimeInputs)
> +        }${
> +          lib.optionalString (inheritPath && runtimeInputs != [ ]) ":"
> +        }${
> +          lib.optionalString inheritPath "$PATH"
> +        }"

Also nice. More generic.
