From: "kilyanni" <kilyanni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unified-memory-framework: init at 1.0.3
Date: Mon, 27 Oct 2025 05:21:57 +0000
Message-ID: <447643.rc2464457720@nixpkgs.nixlore.dev>
In-Reply-To: <447643.rc2443462200@nixpkgs.nixlore.dev>
References: <447643@nixpkgs.nixlore.dev> <447643.rc2443462200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447643#discussion_r2464457720
X-GitHub-Login: kilyanni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/un/unified-memory-framework/package.nix b/pkgs/by-name/un/unified-memory-framework/package.nix
> @@ -0,0 +1,165 @@
> [...]
> +  pkg-config,
> +  cudaPackages,
> +  useJemalloc ? true,
> +  config,
> +  cudaSupport ? config.cudaSupport,
> +  # TODO: Should a flag like config.levelZeroSupport be introduced, use that
> +  #       This flag is a bit of a bike-shedding name right now
> +  levelZeroSupport ? false,

Ah yeah, you're right. I was mixing it up with `unified-runtime` which depends on ICR as well.

Changed to use level-zero unconditionally
