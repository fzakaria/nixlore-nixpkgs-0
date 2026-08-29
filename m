From: "DeeKahy" <DeeKahy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fluxer-canary-bin: init at 2026.1113.44516
Date: Sat, 29 Aug 2026 19:13:07 +0000
Message-ID: <552820.rc3887425032@nixpkgs.nixlore.dev>
In-Reply-To: <552820.rc3860317362@nixpkgs.nixlore.dev>
References: <552820@nixpkgs.nixlore.dev> <552820.rc3860317362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552820#discussion_r3887425032
X-GitHub-Login: DeeKahy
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

Done, and pushed.

I dont think this package was affected by this issue in the first place? Running `nix-instantiate --eval -E '(import ./. { system = "riscv64-linux"; })."fluxer-canary".name'` returned `"fluxer-canary-2026.814.215154"`.

Changed it anyways since it is seemingly sometimes an issue.
