From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mkProtonBinDerivation: init
Date: Thu, 05 Nov 2026 19:26:43 +0000
Message-ID: <580401.rc4485020268@nixpkgs.nixlore.dev>
In-Reply-To: <580401.patch.9db00fa9e88c@nixpkgs.nixlore.dev>
References: <580401@nixpkgs.nixlore.dev> <580401.patch.9db00fa9e88c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580401#discussion_r4485020268
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/proton/mk-proton-bin-derivation.nix b/pkgs/build-support/proton/mk-proton-bin-derivation.nix
> @@ -0,0 +1,140 @@
> [...]
> +            fi
> +
> +            for variant in ${lib.escapeShellArgs (builtins.attrNames finalAttrs.passthru.variants)}; do
> +              update-source-version "''${UPDATE_NIX_ATTR_PATH:-${finalAttrs.pname}}" "$version" \
> +                --ignore-same-version --source-key="variants.$variant.src"
> +            done
> +          '';
> +        }

While useful, I don't think this is the concern of mkProtonBinDerivation. Perhaps this could be offered as another attribute called `proton-bin-update-script`?
