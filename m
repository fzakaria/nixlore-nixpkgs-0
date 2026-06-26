From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bitwarden-desktop: 2026.5.0 -> 2026.6.0, migrated to finalAttrs
Date: Fri, 26 Jun 2026 01:31:38 +0000
Message-ID: <535399.rc3478667655@nixpkgs.nixlore.dev>
In-Reply-To: <535399.rc3478587554@nixpkgs.nixlore.dev>
References: <535399@nixpkgs.nixlore.dev> <535399.rc3478587554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535399#discussion_r3478667655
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

That is normal and expected. Overriding an input with `overrideAttrs` is atypical. Ask yourself: if electron, why not then add every input to the output attrs? Why does every derivation not do that.

Yes, using `override`+`overrideAttrs` can be awkward, but it’s less awkward than the confusion of mixing fn params and derivation attrs. IMO, attrs that are not used by the function (in this case `buildNpmPackage`, but usually `stdenv.mkDerivation`) should be avoided to reduce confusion about their purpose; i.e., seeing it there makes me ask: “how does buildNpmPackage use the `electron` attr?” (it doesn’t, ofc). This has precedent in the move to `env` and the use of `passthru` and `meta`. The case where it’s useful to add to `passthru` is if it is expected some consumer would need to refer to it (which is not the case with bitwarden-desktop).
