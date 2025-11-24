From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] timeshift: move to pkgs/by-name & refactor a bit
Date: Mon, 24 Nov 2025 00:09:56 +0000
Message-ID: <464332.rc2554429414@nixpkgs.nixlore.dev>
In-Reply-To: <464332.patch.9b632787da09@nixpkgs.nixlore.dev>
References: <464332@nixpkgs.nixlore.dev> <464332.patch.9b632787da09@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464332#discussion_r2554429414
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ti/timeshift/package.nix b/pkgs/by-name/ti/timeshift/package.nix
> @@ -56,5 +57,39 @@ stdenvNoCC.mkDerivation {
> [...]
> +        + "This package is a wrapped version of timeshift-unwrapped with"
> +        + lib.optionalString minimal "out"
> +        + " command line utility runtime dependencies"
> +        + lib.optionalString (!minimal) " from ${runtimeDepsStr}"
> +        + "."
> +        + lib.optionalString (!minimal) ''
> +
> +          If you want to use the commands provided by the system, use timeshift-minimal instead.

This sounds like we would be using vendored tools
