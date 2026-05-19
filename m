From: "linsui" <linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aerion: init at 0.3.2
Date: Tue, 19 May 2026 08:36:09 +0000
Message-ID: <521267.rc3264825961@nixpkgs.nixlore.dev>
In-Reply-To: <521267.patch.6f542178213c@nixpkgs.nixlore.dev>
References: <521267@nixpkgs.nixlore.dev> <521267.patch.6f542178213c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521267#discussion_r3264825961
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ae/aerion/package.nix b/pkgs/by-name/ae/aerion/package.nix
> @@ -0,0 +1,116 @@
> [...]
> +
> +  archMap = {
> +    "x86_64-linux" = "x86_64";
> +    "aarch64-linux" = "aarch64";
> +  };
> +  sysArch =
> +    archMap.${stdenv.hostPlatform.system}
> +      or (throw "Unsupported architecture: ${stdenv.hostPlatform.system}");

It works without the flathub-build-env binary so I thought we shouldn't throw here.
