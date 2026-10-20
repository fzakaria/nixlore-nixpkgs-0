From: "charludo" <charludo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fluxer-canary-bin: init at 2026.1113.44516
Date: Tue, 20 Oct 2026 13:40:28 +0000
Message-ID: <552820.rc4325624997@nixpkgs.nixlore.dev>
In-Reply-To: <552820.r5585554586@nixpkgs.nixlore.dev>
References: <552820@nixpkgs.nixlore.dev> <552820.r5585554586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552820#discussion_r4325624997
X-GitHub-Login: charludo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/fluxer-canary/package.nix b/pkgs/by-name/fl/fluxer-canary/package.nix
> @@ -0,0 +1,87 @@
> [...]
> +    };
> +    aarch64-linux = {
> +      arch = "arm64";
> +      hash = "sha256-COICZoxcqENszlXcesOaPQtWyu8pJZjfVZfEms+wN+c=";
> +    };
> +  };
> +
> +  source = sources.${stdenv.hostPlatform.system} or sources.x86_64-linux;

This should not fall back to an unsupported version, rather, 
```suggestion
  source = sources.${stdenv.hostPlatform.system} or (throw "unsupported system");
```
