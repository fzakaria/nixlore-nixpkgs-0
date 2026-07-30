From: "RoGreat" <RoGreat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flatpak-builder-tools: init at 0-unstable-2026-06-09
Date: Thu, 30 Jul 2026 16:27:40 +0000
Message-ID: <544735.rc3684461571@nixpkgs.nixlore.dev>
In-Reply-To: <544735.rc3683138213@nixpkgs.nixlore.dev>
References: <544735@nixpkgs.nixlore.dev> <544735.rc3683138213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544735#discussion_r3684461571
X-GitHub-Login: RoGreat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/flatpak-builder-tools/package.nix b/pkgs/by-name/fl/flatpak-builder-tools/package.nix
> @@ -0,0 +1,51 @@
> [...]
> +    (callPackage ./flatpak-json2yaml.nix { inherit src version; })
> +    (callPackage ./flatpak-node-generator.nix { inherit src version; })
> +    (callPackage ./flatpak-pip-generator.nix { inherit src version; })
> +    (callPackage ./flatpak-poetry-generator.nix { inherit src version; })
> +  ]
> +  ++ lib.optionals withoutPython [
> +    (callPackage ./flatpak-deno-generator.nix { inherit src version; })
> +  ];

I wasn't sure what to do for this. There was another one without a license for swift that also doesn't use Python and instead uses the tool itself (deno or spm). Thought it should be in an optional category to enable those scripts, but didn't see any real standard for that.

It makes sense to do an `enableDeno` one since that's the only one for now. If there's more, then perhaps there should be more flags added later on.
