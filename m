From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fluxer-canary-bin: init at 2026.1113.44516
Date: Wed, 26 Aug 2026 06:53:48 +0000
Message-ID: <552820.rc3860317362@nixpkgs.nixlore.dev>
In-Reply-To: <552820@nixpkgs.nixlore.dev>
References: <552820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552820#discussion_r3860317362
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/fluxer-canary/package.nix b/pkgs/by-name/fl/fluxer-canary/package.nix
> @@ -0,0 +1,89 @@
> [...]
> +      arch = "arm64";
> +      hash = "sha256-COICZoxcqENszlXcesOaPQtWyu8pJZjfVZfEms+wN+c=";
> +    };
> +  };
> +
> +  source =
> +    sources.${stdenv.hostPlatform.system}
> +      or (throw "${pname} has no AppImage for ${stdenv.hostPlatform.system}");

Don't throw on this as this also prevents evaluation on unsupported platforms, see https://github.com/NixOS/nixpkgs/pull/542642 for context
