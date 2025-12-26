From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/activation: avoid build failure with large activation script
Date: Fri, 26 Dec 2025 22:48:20 +0000
Message-ID: <474379.rc2648731216@nixpkgs.nixlore.dev>
In-Reply-To: <474379.rc2648720752@nixpkgs.nixlore.dev>
References: <474379@nixpkgs.nixlore.dev> <474379.rc2648720752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474379#discussion_r2648731216
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/activation/activatable-system.nix b/nixos/modules/system/activation/activatable-system.nix
> @@ -52,36 +46,51 @@ in
> [...]
> +        # We use sed here instead of substitute(InPlace), because the substitute
> +        # functions load the content of the file into a bash variable, which fails
> +        # for very large activation scripts.
> +        # bash
> +        ''
> +          cp ${activationScript} $out/activate
> +          cp ${dryActivationScript} $out/dry-activate
> +          sed --in-place --expression "s|@out@|''${!toplevelVar}|g" $out/activate $out/dry-activate

Good question, the build succeeded, so it seems that it is, but I can make it explicit to make it more robust.
