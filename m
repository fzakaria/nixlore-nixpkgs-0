From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] signal-desktop: hardcode electron version in dictionaries URL
Date: Sat, 06 Sep 2025 02:41:34 +0000
Message-ID: <440441.rc2326388718@nixpkgs.nixlore.dev>
In-Reply-To: <440441.patch.dc3a9ed143c6@nixpkgs.nixlore.dev>
References: <440441@nixpkgs.nixlore.dev> <440441.patch.dc3a9ed143c6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440441#discussion_r2326388718
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/si/signal-desktop/package.nix b/pkgs/by-name/si/signal-desktop/package.nix
> @@ -112,6 +112,11 @@ stdenv.mkDerivation (finalAttrs: {
>      }
>    );
> 
> +  postPatch = ''
> +    substituteInPlace app/updateDefaultSession.ts \
> +      --replace-fail "\''${process.versions.electron}" "`jq -r '.devDependencies.electron' < package.json`"

Please add a comment explaining what this does, in particular that we use the *wrong* version of electron on purpose because otherwise dictionary URLs might 404.
