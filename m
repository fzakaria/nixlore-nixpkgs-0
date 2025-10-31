From: "sgrb" <sgrb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ghc: provide JavaScript CPP command for ghcjs build
Date: Fri, 31 Oct 2025 14:07:47 +0000
Message-ID: <456260.rc2481549150@nixpkgs.nixlore.dev>
In-Reply-To: <456260.rc2476243931@nixpkgs.nixlore.dev>
References: <456260@nixpkgs.nixlore.dev> <456260.rc2476243931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456260#discussion_r2481549150
X-GitHub-Login: sgrb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ghc/common-hadrian.nix b/pkgs/development/compilers/ghc/common-hadrian.nix
> @@ -859,6 +859,12 @@ stdenv.mkDerivation (
> [...]
>        "windres command" "${toolPath "windres" installCC}"
>      ''
> +    + lib.optionalString stdenv.targetPlatform.isGhcjs ''
> +      ghc-settings-edit "$settingsFile" \
> +        "JavaScript CPP command" "${toolPath "cc" installCC}"
> +      ghc-settings-edit "$settingsFile" \
> +        "JavaScript CPP flags" "-E"
> +    ''

> This suggests that there was some kind of fix to 9.12. It's probably better to apply the relevant patch if possible rather than adding an ad hoc workaround.

ghc-9.12 already contains the following in its settings:
`("JavaScript CPP command","/nix/store/6vgakdfz924497pjsplj2cr4qzkg08py-emscripten-4.0.12/bin/emcc"),
("JavaScript CPP flags","-E -CC -Wno-unicode -nostdinc")`
(Seems it worth adding these additional flags to my patch, in addition to `-E`)
