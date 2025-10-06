From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] guile: Clean up derivations, make a generic guile builder
Date: Mon, 06 Oct 2025 16:48:38 +0000
Message-ID: <447898.rc2407415296@nixpkgs.nixlore.dev>
In-Reply-To: <447898@nixpkgs.nixlore.dev>
References: <447898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447898#discussion_r2407415296
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/guile/2.0/default.nix b/pkgs/development/interpreters/guile/2.0/default.nix
> @@ -0,0 +1,58 @@
> [...]
> +  env = lib.optionalAttrs (!stdenv.hostPlatform.isLinux) {
> +    # Work around <https://bugs.gnu.org/14201>.
> +    SHELL = stdenv.shell;
> +    CONFIG_SHELL = stdenv.shell;
> +  };
> +
> +  postInstall = ''
> +    sed -i "$out/lib/pkgconfig/guile"-*.pc    \

same here
