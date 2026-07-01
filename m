From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jemalloc: enable heap profiling by default
Date: Wed, 01 Jul 2026 17:01:21 +0000
Message-ID: <528496.rc3507761240@nixpkgs.nixlore.dev>
In-Reply-To: <528496.patch.d1e81cb2d580@nixpkgs.nixlore.dev>
References: <528496@nixpkgs.nixlore.dev> <528496.patch.d1e81cb2d580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528496#discussion_r3507761240
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/je/jemalloc/package.nix b/pkgs/by-name/je/jemalloc/package.nix
> @@ -9,6 +9,7 @@
>    # Causes segfaults with some software (ex. rustc), but defaults to true for backward
>    # compatibility.
>    stripPrefix ? stdenv.hostPlatform.isDarwin,
> +  enableProf ? true,

If there’s truly no meaningful downside if you don’t enable it at runtime and other distros are all enabling it, I think we can skip the feature flag.
