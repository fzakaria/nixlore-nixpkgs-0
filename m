From: "hatch01" <hatch01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tone3000: init at 0.0.12
Date: Mon, 12 Oct 2026 07:56:38 +0000
Message-ID: <571548.rc4245782330@nixpkgs.nixlore.dev>
In-Reply-To: <571548.r5487875443@nixpkgs.nixlore.dev>
References: <571548@nixpkgs.nixlore.dev> <571548.r5487875443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571548#discussion_r4245782330
X-GitHub-Login: hatch01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/to/tone3000-bin/package.nix b/pkgs/by-name/to/tone3000-bin/package.nix
> @@ -0,0 +1,254 @@
> [...]
> +        echo "Already at the latest version."
> +        exit 0
> +      fi
> +      for platform in ${lib.escapeShellArgs finalAttrs.meta.platforms}; do
> +        update-source-version "tone3000-bin" "$NEW_VERSION" --ignore-same-version --source-key="sources.$platform"
> +      done
> +    '';
> +  };

This is more a question than a review. Could you try if the default updatescripts work? Because for me it would make sense that passthru.sources could be enough, as we just have a simple fetchurl in it.
