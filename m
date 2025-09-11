From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doctest: 2.4.11 -> 2.4.12
Date: Thu, 11 Sep 2025 16:11:03 +0000
Message-ID: <441869.rc2341629914@nixpkgs.nixlore.dev>
In-Reply-To: <441869.rc2338584249@nixpkgs.nixlore.dev>
References: <441869@nixpkgs.nixlore.dev> <441869.rc2338584249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441869#discussion_r2341629914
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/do/doctest/package.nix b/pkgs/by-name/do/doctest/package.nix
> @@ -8,28 +8,41 @@
> [...]
> +  #
> +  # * <https://github.com/doctest/doctest/issues/928>
> +  # * <https://github.com/doctest/doctest/pull/929>
> +  # * <https://github.com/doctest/doctest/issues/950>
> +  env.NIX_CFLAGS_COMPILE = lib.concatStringsSep " " [
> +    "-Wno-error=nrvo"
> +    "-Wno-error=missing-noreturn"
> +  ];

Weird, since the upstream report for `-Wnrvo` talks about GCC 15. Not worth making conditional, I think.
